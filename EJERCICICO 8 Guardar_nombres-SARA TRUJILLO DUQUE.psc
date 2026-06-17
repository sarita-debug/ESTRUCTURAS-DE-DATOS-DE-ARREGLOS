Proceso Guardar_nombres
	
    Definir nombres Como Caracter;
    Definir i Como Entero;
    Dimension nombres[8];
    Escribir "Programa para guardar nombres";
    Para i <- 0 Hasta 7 Hacer
        Escribir "Digite un nombre:";
        Leer nombres[i];
    FinPara
    Escribir "Los nombres ingresados son:";
    Para i <- 0 Hasta 4 Hacer
        Escribir nombres[i];
    FinPara
	
FinProceso
