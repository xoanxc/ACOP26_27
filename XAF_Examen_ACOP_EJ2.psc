Proceso XAF_Examen_ACOP_EJ2
	
	// Definición de variables necesarias
	Definir nombre, apellido1, apellido2, nombreCompleto, iniciales Como Caracter;
	Definir i, totalLetras Como Entero;
	
	// Solicitud y lectura de datos al usuario
	Escribir "Introduce tu nombre:";
	Leer nombre;
	Escribir "Introduce tu primer apellido:";
	Leer apellido1;
	Escribir "Introduce tu segundo apellido:";
	Leer apellido2;
	
	// a) Extraer la primera letra de cada palabra, unirlas y pasarlas a mayúsculas
	iniciales <- Mayusculas(Concatenar(Subcadena(nombre, 0, 0), Concatenar(Subcadena(apellido1, 0, 0), Subcadena(apellido2, 0, 0))));
	
	// b) Unir nombre y apellidos con espacios y convertir todo a mayúsculas
	nombreCompleto <- Concatenar(nombre, Concatenar(" ", Concatenar(apellido1, Concatenar(" ", apellido2))));
	nombreCompleto <- Mayusculas(nombreCompleto);
	
	// c) Contar el total de letras recorriendo la cadena e ignorar los espacios
	totalLetras <- 0;
	Para i <- 0 Hasta Longitud(nombreCompleto) - 1 Con Paso 1 Hacer
		Si Subcadena(nombreCompleto, i, i) <> " " Entonces
			totalLetras <- totalLetras + 1;
		FinSi
	FinPara
	
	// Mostrar resultado al usuario
	Escribir "a) Iniciales: ", iniciales;
	Escribir "b) Nombre completo en mayúsculas: ", nombreCompleto;
	Escribir "c) Número total de letras: ", totalLetras;
FinProceso