Proceso Numero_menor
		
		Definir numeros,i,menor Como Entero;
		Dimension numeros[5];
		Escribir "encuentra el numero menor";
		Para i <- 0 Hasta 4 Hacer
			Escribir "Digite un numero:";
			Leer numeros[i];
		FinPara
				menor <- numeros[0];
			Para i <- 1 Hasta 4 Hacer
			Si numeros[i] < menor Entonces
				menor <- numeros[i];
			FinSi
		FinPara
		Escribir "El numero menor es: ", menor;

	
FinProceso
