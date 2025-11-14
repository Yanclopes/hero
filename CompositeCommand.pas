unit CompositeCommand;

interface

uses
  Generics.Collections,
  Command,
  SysUtils,
  Classes,
  HelpCommand;

type

  TCompositeCommand = class(TCommand)
  private
    FSubCommands: TDictionary<string, ICommand>;
    FSubCommand: ICommand;
  protected
    procedure RegisterSubCommand(ACommand: ICommand);
    property SubCommands: TDictionary<string, ICommand> read FSubCommands;
    property SubCommand: ICommand read FSubCommand write FSubCommand;
  public
    procedure Execute(const Args: TArray<string>);
    constructor Create;
    destructor Destroy; override;
  end;

implementation

constructor TCompositeCommand.Create;
var
  vHelpCmd: THelpCommand;
begin
  inherited Create;
  FSubCommands:= TDictionary<string, ICommand>.Create;
  vHelpCmd:= THelpCommand.Create(FSubCommands);
  RegisterSubCommand(vHelpCmd);
  SubCommand:= vHelpCmd;
end;

destructor TCompositeCommand.Destroy;
begin
  FSubCommands.Free;
  inherited Destroy;
end;

procedure TCompositeCommand.RegisterSubCommand(ACommand: ICommand);
begin
  if (ACommand = nil) or (FSubCommands = nil) then Exit;
  FSubCommands.Add(ACommand.GetKey, ACommand);
end;

procedure TCompositeCommand.Execute(const Args: TArray<string>);
var
  SubCmdKey: string;
  SubCmdArgs: TArray<string>;
  command: ICommand;
  i: Integer;
begin
  if Length(Args) > 0 then
    begin
      SubCmdKey := LowerCase(Args[0]);
      if SubCommands.TryGetValue(SubCmdKey, command) then
        SubCommand:= command;
    end;

  if Length(Args) > 1 then
    begin
      SetLength(SubCmdArgs, Length(Args) - 1);
      for i := 1 to Length(Args) - 1 do
        SubCmdArgs[i - 1] := Args[i];
    end
    else
    begin
      SetLength(SubCmdArgs, 0);
    end;
  SubCommand.Execute(SubCmdArgs);
end;

end.
