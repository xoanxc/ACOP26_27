// Definir un vector de 10 enteros, inicializarlo con valores aleatorios (1 al 10)
// y mostrar cada elemento junto con su cuadrado y su cubo.
Proceso Ejercicio1
	Definir vector_numeros, i, cuadrado, cubo Como Entero;
	Dimension vector_numeros[10];
	
	// Inicializamos el vector con números aleatorios entre 1 y 10
	Para i <- 0 Hasta 9 Con Paso 1 Hacer
		vector_numeros[i] <- Aleatorio(1, 10);
	FinPara
	
	// Recorremos el vector para calcular y mostrar cada número, su cuadrado y su cubo
	Para i <- 0 Hasta 9 Con Paso 1 Hacer
		cuadrado <- vector_numeros[i] * vector_numeros[i];
		cubo <- vector_numeros[i] * vector_numeros[i] * vector_numeros[i];
		
		Escribir "Número: ", vector_numeros[i], " - Cuadrado: ", cuadrado, " - Cubo: ", cubo;
	FinPara
	
FinProceso