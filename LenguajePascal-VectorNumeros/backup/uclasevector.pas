unit UClaseVector;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, UClaseNumero;

type

  { ClaseVector }

  ClaseVector = Class
    private
      dimension: Integer;
      vector: Array[1..50] of Integer;

    public
      constructor Crear;
      procedure cargarRandomico(a,b,cant:integer);
      function mostrarVector():String;
      procedure cargarUnoEnUno(dato:integer);
      function contarPares():integer;
      procedure invertir();
      procedure ejercicio8(vPri,vNPri, vCapi, vNCapi: ClaseVector );

  end;

implementation

{ ClaseVector }

constructor ClaseVector.Crear;
begin
   dimension:=0;
end;
                                   // 1  10 5
procedure ClaseVector.cargarRandomico(a, b, cant: integer);
var
  i:Integer;
begin
  randomize;
  dimension:= cant;
  for i:=1 to dimension do
  begin
    vector[i]:= Random(b-a+1)+a;
  end;
end;

function ClaseVector.mostrarVector(): String;
var
  i:Integer;
  resultado:String;
begin
  resultado:= '| ';
  for i:=1 to dimension do
  begin
    resultado := resultado + IntToStr(vector[i]) + ' | ';
  end;
  result:= resultado;
end;

procedure ClaseVector.cargarUnoEnUno(dato: integer);
begin
  //dimension:=dimension+1;
  inc(dimension);
  vector[dimension]:= dato;
end;

function ClaseVector.contarPares(): integer;
var
  i,contador:Integer;
begin
  contador:=0;
  for i:=1 to dimension do
  begin
    if((vector[i] mod 2) = 0  ) then
    begin
       //contador:=contador + 1;
       inc(contador);
    end;
  end;
  result:= contador;
end;

procedure ClaseVector.invertir();
var
  inicio,aux,auxDimension:integer;
begin
   inicio:= 1;
   auxDimension:= dimension;
   while (inicio < auxDimension) do
   begin
      aux:= vector[inicio];
      vector[inicio]:=vector[auxDimension];
      vector[auxDimension] := aux;
      //inicio:=inicio+1;
      inc(inicio);
      dec(auxDimension);
      //auxDimension:=auxDimension-1;
   end;
end;

procedure ClaseVector.ejercicio8(vPri,vNPri, vCapi, vNCapi: ClaseVector );
var
  i:integer;
  dato:integer;
  objetoNumero: ClaseNumero;
begin
   objetoNumero:= ClaseNumero.create;
   for i:=1 to dimension do
   begin
      dato:= vector[i];
      objetoNumero.setNumero(dato);
      if( objetoNumero.verificarPrimo() = true ) then
          vPri.cargarUnoEnUno( dato )
      else
           vNPri.cargarUnoEnUno(dato);

      if( objetoNumero.verificarCapicua() = true) then
          vCapi.cargarUnoEnUno( dato )
        else
          vNCapi.cargarUnoEnUno(dato);
   end;
end;

end.

