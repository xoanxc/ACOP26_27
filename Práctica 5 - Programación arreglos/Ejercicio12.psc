// Guardar nombres de conductores y kilómetros diarios de la semana,
// calcular el total semanal por conductor y mostrar el resumen.
Proceso Ejercicio12
	Definir Nombre, diasSemana Como Caracter;
	Definir kms, total_kms Como Real;
	Definir i, j Como Entero;
	
	// En perfil estricto las dimensiones deben ser números constantes (ej. 5 conductores)
	Dimension Nombre[5];
	Dimension kms[5, 7];
	Dimension total_kms[5];
	Dimension diasSemana[7];
	
	// Vector auxiliar para mostrar el nombre del día al pedir los datos
	diasSemana[0] <- "Lunes";
	diasSemana[1] <- "Martes";
	diasSemana[2] <- "Miércoles";
	diasSemana[3] <- "Jueves";
	diasSemana[4] <- "Viernes";
	diasSemana[5] <- "Sábado";
	diasSemana[6] <- "Domingo";
	
	// Leemos los datos de cada conductor y acumulamos sus kilómetros semanales
	Para i <- 0 Hasta 4 Con Paso 1 Hacer
		Escribir "";
		Escribir "Introduce el nombre del conductor ", i + 1, ":";
		Leer Nombre[i];
		
		total_kms[i] <- 0;
		
		Para j <- 0 Hasta 6 Con Paso 1 Hacer
			Repetir
				Escribir "Kilómetros realizados el ", diasSemana[j], ":";
				Leer kms[i, j];
				Si kms[i, j] < 0 Entonces
					Escribir "Error: Los kilómetros no pueden ser negativos.";
				FinSi
			Hasta Que kms[i, j] >= 0
			
			total_kms[i] <- total_kms[i] + kms[i, j];
		FinPara
	FinPara
	
	// Mostramos la lista final con el total de kilómetros de cada conductor
	Escribir "";
	Escribir "--- Resumen semanal de kilómetros ---";
	Para i <- 0 Hasta 4 Con Paso 1 Hacer
		Escribir Nombre[i], " ha realizado un total de ", total_kms[i], " km.";
	FinPara
	
FinProceso