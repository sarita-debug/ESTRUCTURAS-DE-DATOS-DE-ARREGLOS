Proceso Numero_mayor
	
    Definir numeros,i,mayor Como Entero;
    Dimension numeros[5];
    Escribir "vamos a encontrar el numero mayor";
    Para i <- 0 Hasta 4 Hacer
        Escribir "Digite un numero:";
        Leer numeros[i];
    FinPara
    mayor <- numeros[0];
    Para i <- 1 Hasta 4 Hacer
        Si numeros[i] > mayor Entonces
            mayor <- numeros[i];
        FinSi
    FinPara
    Escribir "El numero mayor es: ", mayor;
	
FinProceso
