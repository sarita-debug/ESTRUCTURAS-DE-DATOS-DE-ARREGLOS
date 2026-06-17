Proceso Ordenar_numeros
	Definir numeros,i,j,aux Como Entero;
    Dimension numeros[5];
    Escribir "ORDENAR NUMEROS";
    Para i <- 0 Hasta 4 Hacer
        Escribir "Digite un numero:";
        Leer numeros[i];
    FinPara
    Para i <- 0 Hasta 3 Hacer
        Para j <- i + 1 Hasta 4 Hacer
            Si numeros[i] > numeros[j] Entonces
                aux <- numeros[i];
                numeros[i] <- numeros[j];
                numeros[j] <- aux;
            FinSi
        FinPara
    FinPara
    Escribir "Numeros ordenados:";
    Para i <- 0 Hasta 4 Hacer
        Escribir numeros[i];
    FinPara
	
FinProceso
