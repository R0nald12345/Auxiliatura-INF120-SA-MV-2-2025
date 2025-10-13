package negocio;

public class ClaseNumero {
	
	//Atributos (Encapsulamiento)
	private int valorNum; 
	
	
	
	//Constructor
	public ClaseNumero() {
		this.valorNum = 0;
	}
	

	public ClaseNumero(int valorNum) {
		this.valorNum = valorNum;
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
	public int contarDigitosPares(){
		int cont = 0;
		int valorAux = this.valorNum;
		while(valorAux > 0 ) {
			int res = valorAux % 10;
			if(res %2 == 0) {
				cont = cont +1;
			}
			valorAux = valorAux /10;
		}
		return cont;
		
	}
	
	//Verificar Primo 
	public boolean verificarPrimo() {
		int valorAux = this.valorNum;
		for(int i = 2; i<= valorAux; i++ ){
			if(valorAux % i == 0) {
				if(valorAux == i) {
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
		int valorAux = this.valorNum; 
		int cont = 0;
		while(valorAux > 0) {
			int res = valorAux % 10; //5
			nuevoObj.setNumero(res);
			if(nuevoObj.verificarPrimo() == true ) {
				cont = cont +1;
			}
			valorAux = valorAux /10;
		}
		return cont;
	}
	
	
	
	
	//Invertir Numero
	
	public void invertir() {
		int nuevo = 0;
		while(this.valorNum> 0) {
			int res = valorNum % 10;
			nuevo = nuevo * 10 + res;
			this.valorNum = valorNum / 10;
		}
		this.valorNum = nuevo;
	}
	
}
