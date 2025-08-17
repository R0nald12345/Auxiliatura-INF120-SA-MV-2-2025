package presentacion;

import negocio.ClaseNumero;

public class Main {
	
	public static void main(String[] args) {
		
		ClaseNumero objeto1 = new ClaseNumero();
		
		System.out.println("Valor de mi objeto1: " + objeto1.getNumero());
		
		
		objeto1.setNumero(100);
		System.out.println("Valor nuevo de mi objeto1: " + objeto1.getNumero());
		
		
		objeto1.setNumero(200);
		System.out.println("Valor nuevo de mi objeto1: " + objeto1.getNumero());
		
	}
	
	
}
