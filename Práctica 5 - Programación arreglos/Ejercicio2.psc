// Crear un vector de 5 elementos de cadenas de caracteres, inicializarlo por teclado,
// copiar sus elementos en otro vector en orden inverso y mostrarlo por pantalla.
Proceso Ejercicio2
	Definir vectorOriginal, vectorInverso Como Caracter;
	Definir i Como Entero;
	Dimension vectorOriginal[5], vectorInverso[5];
	
	// Rellenamos el primer vector con 5 cadenas introducidas por teclado
	Para i <- 0 Hasta 4 Con Paso 1 Hacer
		Escribir "Introduce la cadena ", i + 1, " de 5:";
		Leer vectorOriginal[i];
	FinPara
	
	// Copiamos los elementos en el segundo vector en orden inverso
	Para i <- 0 Hasta 4 Con Paso 1 Hacer
		vectorInverso[i] <- vectorOriginal[4 - i];
	FinPara
	
	// Mostramos el contenido del vector invertido
	Escribir "Elementos en orden inverso:";
	Para i <- 0 Hasta 4 Con Paso 1 Hacer
		Escribir vectorInverso[i];
	FinPara
	
FinProceso