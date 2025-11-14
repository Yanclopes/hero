unit HelpCommand;

interface

uses
  Command,
  Generics.Collections,
  SysUtils;

type

  THelpCommand = class(TCommand)
  private
    FCommands: TDictionary<string, ICommand>;
  public
    constructor Create(ACommands: TDictionary<string, ICommand>);
    function GetKey: string; override;
    procedure Execute(const Args: TArray<string>); override;
  end;

implementation

function THelpCommand.GetKey: string;
begin Result:= 'help'; end;

constructor THelpCommand.Create(ACommands: TDictionary<string, ICommand>);
begin
  inherited Create;
  FCommands := ACommands;
end;


procedure THelpCommand.Execute(const Args: TArray<string>);
var
  KeyValue: TPair<string, ICommand>;
begin
  Writeln('Lista de comandos disponiveis:');
  Writeln('--------------------------------');

  for KeyValue in FCommands do
  begin
    if KeyValue.Value.GetKey <> GetKey then
      Writeln(Format('* %-10s : %s', [KeyValue.Value.GetKey, KeyValue.Value.GetHelp]));
  end;
  Writeln('--------------------------------');
end;

end.
