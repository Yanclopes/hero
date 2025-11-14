unit SDCreateCommand;

interface

uses
  Command,
  SysUtils,
  Classes,
  Generics.Collections;

type
  TSDCreateCommand = class(TCommand)
  public
    function GetKey: string; override;
    function GetHelp: string; override;
    procedure Execute(const Args: TArray<string>); override;
  end;

implementation

function TSDCreateCommand.GetKey: string;
begin
  Result := 'create';
end;

function TSDCreateCommand.GetHelp: string;
begin
  Result := 'Cria um novo SD. Uso: create <nome>';
end;

procedure TSDCreateCommand.Execute(const Args: TArray<string>);
begin
  if Length(Args) = 0 then
  begin
    Writeln('Erro: Faltou o nome do SD.');
    Writeln('Uso: create <nome>');
    Exit;
  end;

  if Length(Args) > 1 then
  begin
    Writeln('Erro: Argumentos em excesso.');
    Writeln('Uso: create <nome>');
    Exit;
  end;

  Writeln('SD "' + Args[0] + '" criado com sucesso!');
end;

end.
