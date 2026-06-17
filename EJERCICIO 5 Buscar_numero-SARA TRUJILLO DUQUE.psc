Proceso Buscar_numero
	
	Definir numeros Como Entero;
	Definir buscar Como Entero;
	Definir i Como Entero;
	Definir encontrado Como Logico;
	Dimension numeros[7];
	encontrado <- Falso;
	Escribir " BUSCAR NUMERO";
	Para i <- 0 Hasta 6 Hacer
		Escribir "Digite el numero :",;
		Leer numeros[i];
	FinPara
	Escribir "Digite el numero que desea buscar:";
	Leer buscar;
	Para i <- 0 Hasta 6 Hacer
		Si numeros[i] = buscar Entonces
			encontrado <- Verdadero;
		FinSi
	FinPara
	
	Si encontrado Entonces
		Escribir "El numero si se encuentra en el arreglo.";
	SiNo
		Escribir "El numero no se encuentra en el arreglo.";
	FinSi

FinProceso
