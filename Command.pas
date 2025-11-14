unit Command;

interface

uses
  Generics.Collections;

type
  ICommand = interface
    ['{B4A39444-A415-430F-98A7-67A73F7A263C}']
    function GetKey: string;
    function GetHelp: string;
    procedure Execute(const Args: TArray<string>);
  end;

  TCommand = class(TInterfacedObject, ICommand)
  public
    function GetKey: string; virtual; abstract;
    function GetHelp: string; virtual; abstract;
    procedure Execute(const Args: TArray<string>); virtual; abstract;
  end;

implementation

end.
