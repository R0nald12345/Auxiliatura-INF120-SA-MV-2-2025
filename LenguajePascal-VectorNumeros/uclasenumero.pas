unit UClaseNumero;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils,math;

Type

  { ClaseNumero }

  ClaseNumero = Class
    private
      valorNum: Integer;
    public
      constructor create();
      function getNumero():Integer;
      procedure setNumero(nuevoValor:Integer);


      function verificarPrimo():boolean;

      function contarDigito():integer;
      procedure invertirNumero();
      function verificarCapicua():boolean;




  end;


implementation

   //Constructor de la clase Numero
   constructor ClaseNumero.create;
   begin
     valorNum := 0;
   end;

   function ClaseNumero.getNumero(): Integer;
   begin
      result:= valorNum;
   end;

   procedure ClaseNumero.setNumero(nuevoValor: Integer);
   begin
      valorNum := nuevoValor;
   end;



   procedure ClaseNumero.invertirNumero();
   var
     nuevo,res:Integer;
   begin
     nuevo:=0;
     // valorNum = 0
     while(valorNum>0) do
     begin
       res := valorNum mod 10;
       //nuevo 165
       nuevo:= nuevo * 10 + res;
       valorNum:= valorNum div 10;
     end;
     //nuevo = 165
     // valorNum = 0
     valorNum:= nuevo;
     // valorNum = 165
   end;

   function ClaseNumero.verificarCapicua(): boolean;
   var
      numAux,residuo,a: integer;
   begin
      numAux:= valorNum;
      a:=0;
      while(numAux > 0) do
      begin
          residuo := numAux mod 10; // saco dig
          numAux:= numAux div 10;  //cortamos
          a:= a *10 + residuo; //aqui tenra el 3
      end;
      if(a = valorNum ) then
         result:= true
      else
          result:= false;

   end;

   function ClaseNumero.verificarPrimo(): boolean;
   var
     i:Integer;
   begin
     if( valorNum <=  1 ) then
     begin
        result:= false;
     end
     else
     begin
        for i:= 2 to valorNum do
     begin
        if((valorNum mod i) = 0 )then
        begin
           if(valorNum = i )then
           begin
             result := true;
             break;
           end
           else
           begin
              result := false;
              break;
           end;
        end;
     end;
     end;



   end;

   function ClaseNumero.contarDigito(): integer;
   var
     aux,contador:integer;
   begin
      aux:= valorNum;
      contador := 0;
      while(aux > 0 ) do
      begin
         inc(contador);
         //contador:= contador + 1;
         aux := aux div 10;
      end;
      result:= contador;
   end;





end.


