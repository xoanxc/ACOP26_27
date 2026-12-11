// Guardar la temperatura mínima y máxima de 5 días y mostrar:
// 1) Temperatura media de cada día
// 2) Los días con menos temperatura
// 3) Los días cuya temperatura máxima coincide con una leída por teclado
Proceso Ejercicio8
	Definir tempMin, tempMax, media, minGlobal, tempBuscada Como Real;
	Definir i Como Entero;
	Definir encontrado Como Logico;
	Dimension tempMin[5], tempMax[5];
	
	// Leemos las temperaturas mínima y máxima de cada uno de los 5 días
	Para i <- 0 Hasta 4 Con Paso 1 Hacer
		Escribir "Día ", i + 1, " - Introduce la temperatura mínima:";
		Leer tempMin[i];
		
		// Validamos que la temperatura máxima no sea inferior a la mínima del mismo día
		Repetir
			Escribir "Día ", i + 1, " - Introduce la temperatura máxima:";
			Leer tempMax[i];
			
			Si tempMax[i] < tempMin[i] Entonces
				Escribir "Error: La temperatura máxima no puede ser inferior a la mínima (", tempMin[i], " grados).";
			FinSi
		Hasta Que tempMax[i] >= tempMin[i]
		
		// Guardamos la temperatura mínima más baja registrada
		Si i = 0 Entonces
			minGlobal <- tempMin[i];
		SiNo
			Si tempMin[i] < minGlobal Entonces
				minGlobal <- tempMin[i];
			FinSi
		FinSi
	FinPara
	
	// 1. Mostramos la temperatura media de cada día
	Escribir "";
	Escribir "--- Temperatura media de cada día ---";
	Para i <- 0 Hasta 4 Con Paso 1 Hacer
		media <- (tempMin[i] + tempMax[i]) / 2;
		Escribir "Día ", i + 1, ": ", media, " grados";
	FinPara
	
	// 2. Mostramos todos los días que alcanzaron la temperatura mínima más baja
	Escribir "";
	Escribir "--- Días con menos temperatura (", minGlobal, " grados) ---";
	Para i <- 0 Hasta 4 Con Paso 1 Hacer
		Si tempMin[i] = minGlobal Entonces
			Escribir "Día ", i + 1;
		FinSi
	FinPara
	
	// 3. Buscamos coincidencias con una temperatura máxima introducida por teclado
	Escribir "";
	Escribir "Introduce una temperatura máxima a buscar:";
	Leer tempBuscada;
	
	encontrado <- Falso;
	Para i <- 0 Hasta 4 Con Paso 1 Hacer
		Si tempMax[i] = tempBuscada Entonces
			Escribir "El Día ", i + 1, " tuvo una máxima de ", tempBuscada, " grados.";
			encontrado <- Verdadero;
		FinSi
	FinPara
	
	Si encontrado = Falso Entonces
		Escribir "No existe ningún día cuya temperatura máxima sea ", tempBuscada, " grados.";
	FinSi
	
FinProceso