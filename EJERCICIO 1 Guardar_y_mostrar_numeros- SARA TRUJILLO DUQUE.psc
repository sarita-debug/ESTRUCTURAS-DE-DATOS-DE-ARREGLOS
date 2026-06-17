Proceso Guardar_y_mostrar_numeros
	Definir numeros, i Como Entero;
	Dimensionar numeros(5);
	Escribir "Programa para guardar y mostrar 5 numeros";
	Para i<-0 Hasta 4 Hacer
		Escribir "Digite un numero:";
		Leer numeros[i];
	FinPara
	Escribir "Los numeros ingresados son:";
	Para i<-0 Hasta 4 Hacer
		Escribir ' Los numeros son:', numeros[i];
	FinPara
FinProceso
