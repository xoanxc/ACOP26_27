// Inicializar un vector de números con valores aleatorios y ordenarlo de menor a mayor.
Proceso Ejercicio5
	Definir vector, i, j, aux Como Entero;
	Dimension vector[10];
	
	// Inicializamos el vector con 10 números aleatorios entre 1 y 100
	Para i <- 0 Hasta 9 Con Paso 1 Hacer
		vector[i] <- Aleatorio(1, 100);
	FinPara
	
	// Mostramos el vector original desordenado
	Escribir "Vector original:";
	Para i <- 0 Hasta 9 Con Paso 1 Hacer
		Escribir Sin Saltar vector[i], " ";
	FinPara
	Escribir "";
	
	// Ordenamos de menor a mayor mediante el método de la burbuja
	Para i <- 0 Hasta 8 Con Paso 1 Hacer
		Para j <- 0 Hasta 8 - i Con Paso 1 Hacer
			Si vector[j] > vector[j + 1] Entonces
				aux <- vector[j];
				vector[j] <- vector[j + 1];
				vector[j + 1] <- aux;
			FinSi
		FinPara
	FinPara
	
	// Mostramos el vector ya ordenado
	Escribir "Vector ordenado de menor a mayor:";
	Para i <- 0 Hasta 9 Con Paso 1 Hacer
		Escribir Sin Saltar vector[i], " ";
	FinPara
	Escribir "";
	
FinProceso