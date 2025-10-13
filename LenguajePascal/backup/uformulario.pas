unit UFormulario;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, Menus,
  UNumero;

type
  { TForm1 }

  TForm1 = class(TForm)
    Edit1: TEdit;
    Edit2: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    MainMenu1: TMainMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    MenuItem6: TMenuItem;
    MenuItem7: TMenuItem;
    MenuItem8: TMenuItem;
    MenuItem9: TMenuItem;

    procedure FormCreate(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure MenuItem4Click(Sender: TObject);
    procedure MenuItem5Click(Sender: TObject);
    procedure MenuItem6Click(Sender: TObject);
    procedure MenuItem7Click(Sender: TObject);
    procedure MenuItem8Click(Sender: TObject);
    procedure MenuItem9Click(Sender: TObject);
  private
     objetoNum1: ClaseNumero;
  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  objetoNum1:= ClaseNumero.create();
end;

procedure TForm1.MenuItem2Click(Sender: TObject);
begin
  objetoNum1.setNumero(StrToInt(Edit1.Text));
end;

procedure TForm1.MenuItem3Click(Sender: TObject);
begin
   Edit2.Text := IntToStr(objetoNum1.getNumero());
end;

procedure TForm1.MenuItem4Click(Sender: TObject);
begin
  Edit2.Text :=  IntToStr(objetoNum1.contarDigitosPares());
end;

procedure TForm1.MenuItem5Click(Sender: TObject);
begin
   objetoNum1.invertirNumero();
end;

procedure TForm1.MenuItem6Click(Sender: TObject);
begin
  if(objetoNum1.verificarPrimo() = true ) then
  begin
      Edit2.Text := 'Es Primo';
  end
  else
  begin
      Edit2.Text := 'No Es Primo';
  end;

end;

procedure TForm1.MenuItem7Click(Sender: TObject);
begin
   Edit2.text := IntToStr(objetoNum1.contarDigito());
end;

procedure TForm1.MenuItem8Click(Sender: TObject);
var
  res: boolean;
begin
   res := objetoNum1.verificarPar();

   if(res = true) then
     Edit2.text := 'El numero es par'
   else
     Edit2.text := 'El numero no es par';

end;

procedure TForm1.MenuItem9Click(Sender: TObject);
begin
   objetoNum1.modelo1();
end;

end.

