// Leer precios de 5 artículos y cantidades vendidas en 4 sucursales,
// y mostrar estadísticas de ventas y recaudación.
Proceso Ejercicio13
	Definir precios, recaudacionSucursal, recaudacionEmpresa, mayorRecaudacion Como Real;
	Definir cantidades, i, j, totalArticulo, totalSucursal2, sucursalMayor Como Entero;
	
	// Dimensiones constantes en base 0:
	// Filas (i): 4 sucursales (0 a 3) | Columnas (j): 5 artículos (0 a 4)
	Dimension precios[5];
	Dimension cantidades[4, 5];
	Dimension recaudacionSucursal[4];
	
	// 1. Leemos el precio de cada uno de los 5 artículos
	Escribir "--- Introducción de precios ---";
	Para j <- 0 Hasta 4 Con Paso 1 Hacer
		Repetir
			Escribir "Introduce el precio del artículo ", j + 1, " (euros):";
			Leer precios[j];
			Si precios[j] < 0 Entonces
				Escribir "Error: El precio no puede ser negativo.";
			FinSi
		Hasta Que precios[j] >= 0
	FinPara
	
	// 2. Leemos las cantidades vendidas en cada sucursal para cada artículo
	Escribir "";
	Escribir "--- Introducción de cantidades vendidas ---";
	Para i <- 0 Hasta 3 Con Paso 1 Hacer
		Escribir "Sucursal ", i + 1, ":";
		Para j <- 0 Hasta 4 Con Paso 1 Hacer
			Repetir
				Escribir "  Cantidad vendida del artículo ", j + 1, ":";
				Leer cantidades[i, j];
				Si cantidades[i, j] < 0 Entonces
					Escribir "  Error: La cantidad no puede ser negativa.";
				FinSi
			Hasta Que cantidades[i, j] >= 0
		FinPara
	FinPara
	
	// a) Cantidades totales de cada artículo (sumamos por columnas)
	Escribir "";
	Escribir "--- a) Cantidad total vendida por artículo ---";
	Para j <- 0 Hasta 4 Con Paso 1 Hacer
		totalArticulo <- 0;
		Para i <- 0 Hasta 3 Con Paso 1 Hacer
			totalArticulo <- totalArticulo + cantidades[i, j];
		FinPara
		Escribir "Artículo ", j + 1, ": ", totalArticulo, " unidades";
	FinPara
	
	// b) Cantidad total de artículos en la sucursal 2 (índice 1 en base 0)
	totalSucursal2 <- 0;
	Para j <- 0 Hasta 4 Con Paso 1 Hacer
		totalSucursal2 <- totalSucursal2 + cantidades[1, j];
	FinPara
	Escribir "";
	Escribir "--- b) Total de artículos en la Sucursal 2 ---";
	Escribir "Cantidad total: ", totalSucursal2, " unidades";
	
	// c) Cantidad del artículo 3 (índice 2) en la sucursal 1 (índice 0)
	Escribir "";
	Escribir "--- c) Artículo 3 en la Sucursal 1 ---";
	Escribir "Cantidad vendida: ", cantidades[0, 2], " unidades";
	
	// d), e) y f) Recaudación por sucursal, total de la empresa y sucursal líder
	recaudacionEmpresa <- 0;
	Escribir "";
	Escribir "--- d) Recaudación total de cada sucursal ---";
	Para i <- 0 Hasta 3 Con Paso 1 Hacer
		recaudacionSucursal[i] <- 0;
		Para j <- 0 Hasta 4 Con Paso 1 Hacer
			recaudacionSucursal[i] <- recaudacionSucursal[i] + (cantidades[i, j] * precios[j]);
		FinPara
		
		Escribir "Sucursal ", i + 1, ": ", recaudacionSucursal[i], " euros";
		recaudacionEmpresa <- recaudacionEmpresa + recaudacionSucursal[i];
		
		// Comprobamos cuál es la sucursal con mayor recaudación
		Si i = 0 Entonces
			mayorRecaudacion <- recaudacionSucursal[i];
			sucursalMayor <- 1;
		SiNo
			Si recaudacionSucursal[i] > mayorRecaudacion Entonces
				mayorRecaudacion <- recaudacionSucursal[i];
				sucursalMayor <- i + 1;
			FinSi
		FinSi
	FinPara
	
	Escribir "";
	Escribir "--- e) Recaudación total de la empresa ---";
	Escribir "Total empresa: ", recaudacionEmpresa, " euros";
	
	Escribir "";
	Escribir "--- f) Sucursal de mayor recaudación ---";
	Escribir "La Sucursal ", sucursalMayor, " con ", mayorRecaudacion, " euros.";
	
FinProceso