// Crear una matriz de 5x5 enteros, cargarla con valores y mostrar
// la suma de los elementos de cada fila y de cada columna.
Proceso Ejercicio9
	Definir matriz, fila, col, sumaFila, sumaColumna Como Entero;
	Dimension matriz[5, 5];
	
	// Cargamos la tabla bidimensional 5x5 con valores enteros
	// (Puedes usar Aleatorio(1, 10) para probar rápido o Leer matriz[fila, col] para meterlos a mano)
	Para fila <- 0 Hasta 4 Con Paso 1 Hacer
		Para col <- 0 Hasta 4 Con Paso 1 Hacer
			Escribir "Introduce el valor para matriz[", fila, ",", col, "]:";
			Leer matriz[fila, col];
		FinPara
	FinPara
	
	// Mostramos la matriz por pantalla para comprobar visualmente los datos
	Escribir "";
	Escribir "--- Matriz introducida ---";
	Para fila <- 0 Hasta 4 Con Paso 1 Hacer
		Para col <- 0 Hasta 4 Con Paso 1 Hacer
			Escribir Sin Saltar matriz[fila, col], "  ";
		FinPara
		Escribir "";
	FinPara
	
	// Sumamos todos los elementos de cada fila
	Escribir "";
	Escribir "--- Suma de cada fila ---";
	Para fila <- 0 Hasta 4 Con Paso 1 Hacer
		sumaFila <- 0;
		Para col <- 0 Hasta 4 Con Paso 1 Hacer
			sumaFila <- sumaFila + matriz[fila, col];
		FinPara
		Escribir "Fila ", fila + 1, ": ", sumaFila;
	FinPara
	
	// Sumamos todos los elementos de cada columna
	Escribir "";
	Escribir "--- Suma de cada columna ---";
	Para col <- 0 Hasta 4 Con Paso 1 Hacer
		sumaColumna <- 0;
		Para fila <- 0 Hasta 4 Con Paso 1 Hacer
			sumaColumna <- sumaColumna + matriz[fila, col];
		FinPara
		Escribir "Columna ", col + 1, ": ", sumaColumna;
	FinPara
	
FinProceso