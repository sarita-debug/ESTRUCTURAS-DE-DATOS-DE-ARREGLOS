Proceso Promedio_arreglo
    Definir numeros,i,suma Como Entero;
    Definir promedio Como Real;
    Dimension numeros[5];
    Escribir "Programa para calcular el promedio de 5 numeros";
    suma <- 0;
    Para i <- 0 Hasta 4 Hacer
        Escribir "Digite un numero:";
        Leer numeros[i];
        suma <- suma + numeros[i];
    FinPara
    promedio <- suma / 5;
    Escribir "El promedio es: ", promedio;
	
FinProceso
