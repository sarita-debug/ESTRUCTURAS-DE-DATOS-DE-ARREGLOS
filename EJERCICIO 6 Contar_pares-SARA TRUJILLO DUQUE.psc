Proceso Contar_pares
	
    Definir numeros,i,contador Como Entero;
    Dimension numeros[7];
    contador <- 0;
    Escribir "Vamos a Contar numeros pares";
    Para i <- 0 Hasta 6 Hacer
        Escribir "Digite un numero:";
        Leer numeros[i];
		
        Si numeros[i] Mod 2 = 0 Entonces
            contador <- contador + 1;
        FinSi
    FinPara
    Escribir "Cantidad de numeros pares: ", contador;

FinProceso
