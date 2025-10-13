package presentacion;

import negocio.ClaseNumero;

public class Main {
	
	public static void main(String[] args) {
			
		
		ClaseNumero objeto1 = new ClaseNumero();
		
		
		System.out.println("Valor de mi objeto1: " + objeto1.getNumero());
		
		
		objeto1.setNumero(678);
		System.out.println("Valor de mi objeto1: " + objeto1.getNumero());
		
		
		objeto1.invertir();
		
		System.out.println("Valor de mi objeto1: " + objeto1.getNumero());
		/*
		
		int resultado = objeto1.obtenerDigitosPares();
		System.out.println("Resultado de Digitos pares "+ resultado);
		
		boolean res1 = objeto1.verificarPrimo();
		System.out.println("Resultado Primo "+ res1);
		
		int res = objeto1.contarDigitosPrimos();
		System.out.println("Cantidad de Digitos Primos " + res);
		*/
	
		
	}
	
}
