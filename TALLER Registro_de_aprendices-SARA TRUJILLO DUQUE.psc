Proceso Registro_de_aprendices
	definir i, j, edades,EDADMEN, edadAlta, contMay, contRango, cantRep, cant18, total ,SUMAA como entero;
	definir nombres, nomRep, opc1, opc2, opc3, opc4,YonD,YonC, nomMen,nomBus Como Caracter;
	definir existe Como Logico;
	definir promA Como Real;
	dimension nombres[31];
	dimension edades[31];
	dimension nomRep[31];
	
	escribir " Dame los 29 alumnos que tienes";
	
	total <- 29;
	edadAlta <- 0;
	cantRep <- 0;
	j <- 0;
	cant18 <- 0;
	
	Para i <- 0 Hasta 28 Hacer
		
		escribir "Dame del nombre del aprendiz:";
		leer nombres[i];
		escribir "Dame la edad de: ", nombres[i];
		leer edades[i];
		
	FinPara
	
	escribir "¿Vas a agregar un nuevo aprendiz al comienzo? si/N";
	leer opc1;
	
	escribir "¿Vas a agregar un nuevo aprendiz al final? si/N";
	leer opc2;
	
	Si (opc1="Si" O opc1="si") Y (opc2="Si" O opc2="si") Entonces
		
		total <- total + 2;
		
		escribir "Para el aprendiz al comienzo dame su nombre y luego su edad:";
		
		Para i <- 28 Hasta 0 Con Paso -1 Hacer
			
			nombres[i+1] <- nombres[i];
			edades[i+1] <- edades[i];
			
		FinPara
		
		leer nombres[0];
		leer edades[0];
		
		escribir "Para el aprendiz al final dame su nombre y luego su edad:";
		
		leer nombres[30];
		leer edades[30];
		
	SiNo
		
		Si (opc1="SI" O opc1="si") Y (opc2="No" O opc2="no") Entonces
			
			total <- total + 1;
			
			escribir "Para el aprendiz al comienzo dame su nombre y luego su edad:";
			
			Para i <- 28 Hasta 0 Con Paso -1 Hacer
				
				nombres[i+1] <- nombres[i];
				edades[i+1] <- edades[i];
				
			FinPara
			
			leer nombres[0];
			leer edades[0];
			
		FinSi
		
	FinSi
	
	Si (opc1="No" O opc1="no") Y (opc2="SI" O opc2="si") Entonces
		
		total <- total + 1;
		
		escribir "Para el aprendiz al final dame su nombre y luego su edad:";
		
		leer nombres[29];
		leer edades[29];
		
	FinSi
	escribir "Desea borrar un aprendiz? Y/N";
	leer yonD;
	
	si yonD="Y" o yonD="y" Entonces
		
		escribir "Como es el nombre del aprendiz?";
		leer nomBus;
		
		Para i<-0 Hasta total-1 Hacer
			
			Si nombres[i]=nomBus Entonces
				
				Para j<-i Hasta total-2 Hacer
					
					nombres[j] <- nombres[j+1];
					edades[j] <- edades[j+1];
					
				FinPara
				
				total <- total-1;
				
			FinSi
			
		FinPara
		
	FinSi
	escribir "Deseas buscar un aprendiz? Y/N";
	leer yonC;
	
	si yonC="Y" o yonC="y" Entonces
		
		escribir "Como es el nombre del aprendiz?";
		leer nomBus;
		
		existe <- Falso;
		
		para i<-0 hasta total-1 Hacer
			
			si nomBus=nombres[i] Entonces
				
				escribir "El aprendiz ", nombres[i];
				escribir "Edad: ", edades[i];
				escribir "Posicion: ", i+1;
				
				existe <- Verdadero;
				
			FinSi
			
		FinPara
		
		si existe=Falso Entonces
			
			escribir nomBus," no existe en la base de datos";
			
		FinSi
		
	FinSi
	
	
	escribir "Los registros del 1 al 10 son:";
	
	para i<-0 hasta 9 Hacer
		
		escribir nombres[i]," - ", edades[i];
		
	FinPara
	
	
	escribir "Los registros del 11 al 20 son:";
	
	para i<-10 hasta 19 Hacer
		
		escribir nombres[i]," - ", edades[i];
		
	FinPara
	
	
	escribir "Los registros del 10 al 20 son:";
	
	para i<-9 hasta 19 Hacer
		
		escribir nombres[i]," - ", edades[i];
		
	FinPara
	
	
	escribir "Posiciones pares:";
	
	para i<-0 hasta total-1 Hacer
		
		si (i+1)%2=0 Entonces
			
			escribir nombres[i]," - ", edades[i];
			
		FinSi
		
	FinPara
	edadAlta <- 0;
	cantRep <- 0;
	j <- 0;
	cant18 <- 0;
	sumaA <- 0;
	edadMen <- edades[0];
	contMay <- 0;
	contRango <- 0;
	
	
	para i<-0 hasta total-1 Hacer
		
		sumaA <- sumaA + edades[i];
		
		Si edades[i] < edadMen Entonces
			edadMen <- edades[i];
			nomMen <- nombres[i];
		FinSi
		
		Si edades[i] >= 18 Entonces
			contMay <- contMay + 1;
		FinSi
		
		Si edades[i] >= 18 Y edades[i] <= 25 Entonces
			contRango <- contRango + 1;
		FinSi
		
		si edades[i]=edadAlta Entonces
			
			cantRep <- cantRep+1;
			nomRep[j] <- nombres[i];
			j <- j+1;
			
		FinSi
		
		si edades[i]>edadAlta Entonces
			
			cantRep <- 1;
			j <- 0;
			
			edadAlta <- edades[i];
			
			nomRep[j] <- nombres[i];
			
			j <- j+1;
			
		FinSi
		
		si edades[i]=18 Entonces
			
			cant18 <- cant18+1;
			
		FinSi
		
	FinPara
	
	
	escribir "===== DATOS GUARDADOS =====";
	
	para i<-0 hasta total-1 Hacer
		
		escribir "Nombre: ", nombres[i];
		escribir "Edad: ", edades[i];
		
	FinPara
	
	
	escribir "La mayor edad es: ", edadAlta;
	
	si cantRep=1 Entonces
		
		escribir "Aprendiz con mayor edad: ", nomRep[0];
		
	FinSi
	si cantRep>1 Entonces
		
		escribir "Cantidad con la edad mas alta: ", cantRep;
		
		para i<-0 hasta cantRep-1 Hacer
			
			escribir nomRep[i];
			
		FinPara
		
	FinSi
	escribir "Cantidad de aprendices con 18 anos: ", cant18;
	promA <- sumaA / total;
	
	escribir "===== RETO ADICIONAL =====";
	
	escribir "Promedio de edades: ", promA;
	
	escribir "Aprendiz mas joven: ", nomMen;
	escribir "Edad mas joven: ", edadMen;
	
	escribir "Cantidad de mayores de edad: ", contMay;
	
	escribir "Cantidad entre 18 y 25 anos: ", contRango;
	

	
FinProceso
