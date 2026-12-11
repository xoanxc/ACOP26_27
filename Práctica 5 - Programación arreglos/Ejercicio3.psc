// Leer 5 notas (entre 0 y 10) en un vector y mostrar todas las notas,
// la nota media, la nota más alta y la nota más baja.
Proceso Ejercicio3
	Definir notas, suma, media, notaMayor, notaMenor Como Real;
	Definir i Como Entero;
	Dimension notas[5];
	
	suma <- 0;
	
	// Leemos las 5 notas validando que estén comprendidas entre 0 y 10
	Para i <- 0 Hasta 4 Con Paso 1 Hacer
		Repetir
			Escribir "Introduce la nota ", i + 1, " (0 a 10):";
			Leer notas[i];
			Si notas[i] < 0 O notas[i] > 10 Entonces
				Escribir "Error: La nota debe estar entre 0 y 10.";
			FinSi
		Hasta Que notas[i] >= 0 Y notas[i] <= 10
		
		suma <- suma + notas[i];
		
		// Tomamos la primera nota como referencia inicial para mayor y menor
		Si i = 0 Entonces
			notaMayor <- notas[i];
			notaMenor <- notas[i];
		SiNo
			Si notas[i] > notaMayor Entonces
				notaMayor <- notas[i];
			FinSi
			Si notas[i] < notaMenor Entonces
				notaMenor <- notas[i];
			FinSi
		FinSi
	FinPara
	
	media <- suma / 5;
	
	// Mostramos todas las notas almacenadas en el vector
	Escribir "Notas introducidas:";
	Para i <- 0 Hasta 4 Con Paso 1 Hacer
		Escribir "Nota ", i + 1, ": ", notas[i];
	FinPara
	
	Escribir "Nota media: ", media;
	Escribir "Nota más alta: ", notaMayor;
	Escribir "Nota más baja: ", notaMenor;
	
FinProceso