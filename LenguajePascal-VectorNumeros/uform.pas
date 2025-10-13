unit UForm;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls,
  Menus, UClaseVector;

type

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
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
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Label3Click(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure MenuItem4Click(Sender: TObject);
    procedure MenuItem5Click(Sender: TObject);
    procedure MenuItem6Click(Sender: TObject);
    procedure MenuItem7Click(Sender: TObject);
    procedure MenuItem9Click(Sender: TObject);

  private
     objetoVector:ClaseVector;
     //voy a crear mas objetos Vectores

     objetoVectorPrimo:ClaseVector;
     objetoVectorNoPrimo:ClaseVector;
     objetoVectorCapicua:ClaseVector;
     objetoVectorNocapicua:ClaseVector;
  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.Label3Click(Sender: TObject);
begin

end;

procedure TForm1.MenuItem2Click(Sender: TObject);
var
  a,b,cant:integer;
begin
  //a:=    StrToInt(Edit1.text);
  //b:=    StrToInt(Edit2.text);
  //cant:= StrToInt(Edit3.text);

  a:= StrToInt(InputBox('Adiciona Rango A', '', ''));
  b:= StrToInt(InputBox('Adiciona Rango B', '', ''));
  cant:= StrToInt(InputBox('Indica Cantidad', '', ''));

  objetoVector.cargarRandomico(a,b,cant);
end;

procedure TForm1.MenuItem3Click(Sender: TObject);
begin
  Edit4.text := objetoVector.mostrarVector();
end;

procedure TForm1.MenuItem4Click(Sender: TObject);
var
 dato:Integer;
begin
   dato:= StrToInt(InputBox('Agrega un Dato', '', ''));
   objetoVector.cargarUnoEnUno(dato);
   Edit4.text := objetoVector.mostrarVector();
end;

procedure TForm1.MenuItem5Click(Sender: TObject);
var
 res:Integer;
begin

  res:= objetoVector.contarPares();
  ShowMessage('La cantidad de pares es: ' + IntToStr(res));


end;

procedure TForm1.MenuItem6Click(Sender: TObject);
begin
   objetoVector.invertir();
end;

procedure TForm1.MenuItem7Click(Sender: TObject);
begin
  objetoVector.ejercicio8(objetoVectorPrimo,objetoVectorNoPrimo,objetoVectorCapicua,objetoVectorNocapicua );
end;

procedure TForm1.MenuItem9Click(Sender: TObject);
begin
    Edit5.Text := objetoVectorPrimo.mostrarVector();
    Edit6.Text := objetoVectorNoPrimo.mostrarVector();
    Edit7.Text := objetoVectorCapicua.mostrarVector();
    Edit8.Text := objetoVectorNocapicua.mostrarVector();
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
   objetoVector:=  ClaseVector.create;

   objetoVectorPrimo:=  ClaseVector.create;
   objetoVectorNoPrimo:=  ClaseVector.create;
   objetoVectorCapicua:=  ClaseVector.create;
   objetoVectorNocapicua:=  ClaseVector.create;
end;

procedure TForm1.Button1Click(Sender: TObject);
var
 dato:Integer;
begin
   dato:= StrToInt(InputBox('Agrega un Dato', '', ''));
   objetoVector.cargarUnoEnUno(dato);
   Edit4.text := objetoVector.mostrarVector();
end;

end.

