// Declarar tres vectores de 5 enteros, pedir valores para los dos primeros
// y calcular en el tercero la suma elemento a elemento.
Proceso Ejercicio7
	Definir vector1, vector2, vector3, i Como Entero;
	Dimension vector1[5], vector2[5], vector3[5];
	
	// Solicitamos los 5 valores del primer vector
	Escribir "Introduce los 5 valores para vector1:";
	Para i <- 0 Hasta 4 Con Paso 1 Hacer
		Escribir "vector1[", i, "]:";
		Leer vector1[i];
	FinPara
	
	// Solicitamos los 5 valores del segundo vector
	Escribir "Introduce los 5 valores para vector2:";
	Para i <- 0 Hasta 4 Con Paso 1 Hacer
		Escribir "vector2[", i, "]:";
		Leer vector2[i];
	FinPara
	
	// Calculamos la suma posición por posición y mostramos el resultado
	Escribir "Resultado de vector3 (vector1 + vector2):";
	Para i <- 0 Hasta 4 Con Paso 1 Hacer
		vector3[i] <- vector1[i] + vector2[i];
		Escribir "Posición ", i, ": ", vector1[i], " + ", vector2[i], " = ", vector3[i];
	FinPara
	
FinProceso