program hero;

{$APPTYPE CONSOLE}

uses
  SysUtils,
  Generics.Collections,
  StrUtils,
  Classes,
  HelpCommand,
  Command,
  SDCommand,
  CompositeCommand in 'CompositeCommand.pas';

var
  Commands: TDictionary<string, ICommand>;

procedure RegisterCommand(ACommand: ICommand);
begin
  if ACommand = nil then Exit;
  Commands.Add(ACommand.GetKey, ACommand);
end;

procedure RegisterCommands;
begin
  RegisterCommand(TSDCommand.Create());
  RegisterCommand(THelpCommand.Create(Commands))
end;

procedure ExecuteCommand(const AKey: string; const AArgs: TArray<string>);
var
  CmdToExec: ICommand;
begin
  if Commands.TryGetValue(LowerCase(AKey), CmdToExec) then
  begin
    CmdToExec.Execute(AArgs);
  end
  else
  begin
    Writeln('Erro: Comando "' + AKey + '" nao reconhecido.');
  end;
end;


procedure RunSingleCommand;
var
  CmdKey: string;
  CmdArgs: TArray<string>;
  i: Integer;
begin
  CmdKey := ParamStr(1);

  if ParamCount > 1 then
  begin
    SetLength(CmdArgs, ParamCount - 1);
    for i := 2 to ParamCount do
      CmdArgs[i - 2] := ParamStr(i);
  end
  else
  begin
    SetLength(CmdArgs, 0);
  end;

  ExecuteCommand(CmdKey, CmdArgs);
end;


var
  EmptyArgs: TArray<string>;

begin
  Commands := TDictionary<string, ICommand>.Create;
  try
    RegisterCommands;

    if ParamCount = 0 then
    begin
      ExecuteCommand('help', EmptyArgs);
    end
    else
    begin
      RunSingleCommand;
    end;

  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;

  Commands.Free;
end.
