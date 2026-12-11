// Pedir un número de mes (1 al 12) y mostrar su nombre y cantidad de días usando vectores.
Proceso Ejercicio6
	Definir nombresMeses Como Caracter;
	Definir diasMeses, numMes Como Entero;
	Dimension nombresMeses[12], diasMeses[12];
	
	// Inicializamos el vector con los nombres de los 12 meses (índices 0 a 11)
	nombresMeses[0] <- "Enero";
	nombresMeses[1] <- "Febrero";
	nombresMeses[2] <- "Marzo";
	nombresMeses[3] <- "Abril";
	nombresMeses[4] <- "Mayo";
	nombresMeses[5] <- "Junio";
	nombresMeses[6] <- "Julio";
	nombresMeses[7] <- "Agosto";
	nombresMeses[8] <- "Septiembre";
	nombresMeses[9] <- "Octubre";
	nombresMeses[10] <- "Noviembre";
	nombresMeses[11] <- "Diciembre";
	
	// Inicializamos el vector paralelo con los días de cada mes
	diasMeses[0] <- 31;
	diasMeses[1] <- 28;
	diasMeses[2] <- 31;
	diasMeses[3] <- 30;
	diasMeses[4] <- 31;
	diasMeses[5] <- 30;
	diasMeses[6] <- 31;
	diasMeses[7] <- 31;
	diasMeses[8] <- 30;
	diasMeses[9] <- 31;
	diasMeses[10] <- 30;
	diasMeses[11] <- 31;
	
	Escribir "Introduce un número de mes (1 al 12):";
	Leer numMes;
	
	// Validamos que el número esté en el rango correcto
	Si numMes >= 1 Y numMes <= 12 Entonces
		// Restamos 1 al número introducido para acceder al índice correcto en base 0
		Escribir "El mes ", numMes, " es ", nombresMeses[numMes - 1], " y tiene ", diasMeses[numMes - 1], " días.";
	SiNo
		Escribir "Error: El número de mes debe estar entre 1 y 12.";
	FinSi
	
FinProceso