package negocio;

public class ClaseNumero {
	
	//Atributos (Encapsulamiento)
	private int valorNum; 
	
	//Constructor
	public ClaseNumero() {
		this.valorNum = 0;
	}
	
	//modificadores de acceso (getters = Funcion, setters = procedimiento)
	
	//funcion
	public int getNumero() {
		return this.valorNum;
	}
	
	//procedimiento
	public void setNumero(int nuevoNumero) {
		this.valorNum = nuevoNumero;
	}
	
	//contar Digitos
	
	//Contar Digitos pares
	public int obtenerDigitosPares(){
		int cont = 0;
		while(valorNum > 0 ) {
			int res = valorNum % 10;
			if(res %2 == 0) {
				cont = cont +1;
			}
			valorNum = valorNum /10;
		}
		return cont;
		
	}
	
	//Verificar Primo 
	public boolean verificarPrimo() {
		for(int i = 2; i<= valorNum; i++ ){
			if(valorNum % i == 0) {
				if(valorNum == i) {
					return true;
				}else {
					return false;
				}
			}
		}
		return false;
	}
	
	// valorNum = 365
	//Contar Primos
	public int contarDigitosPrimos() {
		ClaseNumero nuevoObj = new ClaseNumero(); // 5
		int cont = 0;
		while(valorNum > 0) {
			int res = valorNum % 10; //5
			nuevoObj.setNumero(res);
			if(nuevoObj.verificarPrimo() == true ) {
				cont = cont +1;
			}
			valorNum = valorNum /10;
		}
		return cont;
	}
	
	
	
	
	//Explicar puntero e instancia
	
}
