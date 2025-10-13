unit UNumero;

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
      function contarDigitosPares():integer;

      function verificarPrimo():boolean;

      function contarDigito():integer;
      procedure invertirNumero();
      function verificarPar():boolean;

      procedure modelo1();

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

   function ClaseNumero.contarDigitosPares(): integer;
   var
     cont,res,valorAux: Integer;
   begin
      cont:= 0;
      //ValorNum = 561
      valorAux:= valorNum;
      //valorAux = 0  ---> 1
      while(valorAux > 0) do
      begin
        res:= valorAux mod 10;
        if(res mod 2 = 0) then
        begin
           cont := cont + 1;
        end;
        //Corta el digito
        valorAux:= valorAux div 10;
      end;
      result:= cont;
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

   function ClaseNumero.verificarPrimo(): boolean;
   var
     i:Integer;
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

   function ClaseNumero.verificarPar(): boolean;
   begin
        //result := (valorNum mod 2) = 0;

        if((valorNum mod 2) = 0) then
          result:= true
        else
          result:= false;

   end;

   procedure ClaseNumero.modelo1();
   var
      cant2,cant,divisor,contPot,cont,res,auxDer,residuo,cociente,total:integer;
      objetoNumerico2: ClaseNumero;
   begin
      cant := contarDigito();
      cant2 := Round(cant / 2);
       divisor := Round(power(10, cant2));
       objetoNumerico2 := ClaseNumero.create;
      if( verificarPar() = true ) then
      begin
         residuo := valorNum mod divisor;
         cociente := valorNum div divisor;
         //Tomar en cuenta
         objetoNumerico2.setNumero(residuo);
         objetoNumerico2.invertirNumero();
         valorNum := ( cociente * divisor ) + objetoNumerico2.getNumero();

      end
      else
      begin
         auxDer:=0;
         contPot:=0;
         total:= cant - cant2;
         cont:=0;
         while(cont< total) do
         begin
           res := valorNum mod 10;
           inc(cont); //cont:= cont +1
           auxDer := ( res * Round(power(10, contPot)) ) + auxDer ;
           inc(contPot);
           valorNum := valorNum div 10;
         end;
         invertirNumero();
          valorNum := ( valorNum * Round(power(10, contPot)) ) + auxDer ;
       end;
    end;

end.

