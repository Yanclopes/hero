unit SDCommand;

interface

uses
  CompositeCommand,
  Command,
  SDCreateCommand,
  SysUtils,
  Generics.Collections;

type
  TSDCommand = class(TCompositeCommand)
  private
    procedure ShowHelp;
  public
    constructor Create;

    function GetKey: string; override;
    function GetHelp: string; override;
  end;

implementation

constructor TSDCommand.Create;
begin
  inherited Create;

  RegisterSubCommand(TSDCreateCommand.Create);
end;

function TSDCommand.GetKey: string;
begin
  Result := 'sd';
end;

function TSDCommand.GetHelp: string;
begin
  Result := 'Gerencia os SDs. Use "sd help" para saber mais.';
end;


procedure TSDCommand.ShowHelp;
var
  KeyValue: TPair<string, ICommand>;
begin
  Writeln('Uso: hero sd <subcomando> [argumentos]');
  Writeln;
  Writeln('Subcomandos disponiveis:');

  for KeyValue in SubCommands do
  begin
    Writeln(Format('  %-10s : %s', [KeyValue.Key, KeyValue.Value.GetHelp]));
  end;
end;

end.
