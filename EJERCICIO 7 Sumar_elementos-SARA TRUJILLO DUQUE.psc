Proceso Sumar_elementos
	
    Definir numeros,i,suma Como Entero;
    Dimension numeros[5];
    suma <- 0;
    Escribir "Programa para sumar los elementos";
    Para i <- 0 Hasta 4 Hacer
        Escribir "Digite un numero:";
        Leer numeros[i];
		
        suma <- suma + numeros[i];
    FinPara
    Escribir "La suma total es: ", suma;

FinProceso
