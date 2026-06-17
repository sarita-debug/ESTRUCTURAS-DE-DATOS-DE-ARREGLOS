Proceso Bajo_Stock
    Definir stock, i Como Entero;
    Definir producto Como Caracter;
    Dimension stock[5];
    Dimension producto[5];
    Para i <- 0 Hasta 4 Hacer
		
        Escribir "Ingrese el nombre del producto:";
        Leer producto[i];
		
        Escribir "Ingrese la cantidad disponible de ", producto[i], ":";
        Leer stock[i];
		
    FinPara
    Escribir " REPORTE DE PRODUCTOS CON BAJO STOCK ";
    Para i <- 0 Hasta 4 Hacer
		
        Si stock[i] < 10 Entonces
            Escribir producto[i], " tiene solo ", stock[i], " unidades disponibles.";
        FinSi
		
    FinPara

	
FinProceso
