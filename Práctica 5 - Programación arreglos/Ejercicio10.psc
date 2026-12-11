// Crear una matriz de 5x5 llamada 'diagonal', rellenar su diagonal con 1
// y el resto con 0, y mostrarla por pantalla.
Proceso Ejercicio10
	Definir diagonal, fila, col Como Entero;
	Dimension diagonal[5, 5];
	
	// Cargamos la matriz: 1 en la diagonal principal y 0 en el resto
	Para fila <- 0 Hasta 4 Con Paso 1 Hacer
		Para col <- 0 Hasta 4 Con Paso 1 Hacer
			Si fila = col Entonces
				diagonal[fila, col] <- 1;
			SiNo
				diagonal[fila, col] <- 0;
			FinSi
		FinPara
	FinPara
	
	// Mostramos el contenido de la matriz por pantalla
	Escribir "--- Matriz Diagonal (5x5) ---";
	Para fila <- 0 Hasta 4 Con Paso 1 Hacer
		Para col <- 0 Hasta 4 Con Paso 1 Hacer
			Escribir Sin Saltar diagonal[fila, col], " ";
		FinPara
		Escribir "";
	FinPara
	
FinProceso