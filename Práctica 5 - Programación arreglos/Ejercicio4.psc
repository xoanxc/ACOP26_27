// Declarar un vector de 10 enteros, rellenarlo hasta que se llene o se introduzca
// un número negativo, e imprimir solo los elementos válidos introducidos.
Proceso Ejercicio4
	Definir vector, num, cantidad, i Como Entero;
	Dimension vector[10];
	
	cantidad <- 0;
	
	Escribir "Introduce un número entero (negativo para terminar):";
	Leer num;
	
	// Rellenamos mientras haya espacio (índices 0 a 9) y el número no sea negativo
	Mientras cantidad < 10 Y num >= 0 Hacer
		vector[cantidad] <- num;
		cantidad <- cantidad + 1;
		
		// Solo pedimos otro número si aún queda hueco en el vector
		Si cantidad < 10 Entonces
			Escribir "Introduce otro número entero (negativo para terminar):";
			Leer num;
		FinSi
	FinMientras
	
	// Mostramos únicamente los elementos válidos almacenados
	Si cantidad > 0 Entonces
		Escribir "Elementos introducidos en el vector:";
		Para i <- 0 Hasta cantidad - 1 Con Paso 1 Hacer
			Escribir "Posición ", i, ": ", vector[i];
		FinPara
	SiNo
		Escribir "No se introdujo ningún número válido.";
	FinSi
	
FinProceso