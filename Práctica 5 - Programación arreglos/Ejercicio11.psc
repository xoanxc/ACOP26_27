// Crear una matriz de 5x15 llamada 'marco', rellenar los bordes con 1
// y el interior con 0, y mostrarla por pantalla.
Proceso Ejercicio11
	Definir marco, fila, col Como Entero;
	Dimension marco[5, 15];
	
	// Cargamos la matriz: 1 en los bordes exteriores y 0 en el interior
	Para fila <- 0 Hasta 4 Con Paso 1 Hacer
		Para col <- 0 Hasta 14 Con Paso 1 Hacer
			// Comprobamos si estamos en la primera/última fila o en la primera/última columna
			Si fila = 0 O fila = 4 O col = 0 O col = 14 Entonces
				marco[fila, col] <- 1;
			SiNo
				marco[fila, col] <- 0;
			FinSi
		FinPara
	FinPara
	
	// Mostramos el contenido de la matriz por pantalla
	Para fila <- 0 Hasta 4 Con Paso 1 Hacer
		Para col <- 0 Hasta 14 Con Paso 1 Hacer
			Escribir Sin Saltar marco[fila, col];
		FinPara
		Escribir "";
	FinPara
	
FinProceso