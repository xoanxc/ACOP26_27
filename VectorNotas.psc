Proceso VectorNotas
	Definir notas Como Entero;
	Dimensionar notas(5);
	Definir tam_notas Como Entero;
	Definir nota_media Como Real;
	Definir suma, nota_max, nota_min Como Entero;
	Definir indice Como Entero;
	tam_notas <- 5;
	Para indice <- 0 Hasta tam_notas Hacer
		Repetir
			Escribir Sin Saltar "Introduce la nota", indice+1, ": ";
			Leer notas[indice];
		Hasta Que notas[indice] >= 0 Y notas[indice] <= 10;
	FinPara
	nota_max <- notas[0];
	nota_min <- notas[0];
	suma <- 0;
	
	Para indice <- 0 Hasta tam_notas - 1 Hacer
		suma<-suma+notas[indice];
		Si notas[indice] > nota_max Entonces
			nota_max <- notas[indice];
		FinSi
		Si notas[indice] < nota_min Entonces
			nota_min <- notas[indice];
		FinSi
	FinPara
	
	nota_media <- suma/tam_notas;
	
	Escribir "";
	Escribir Sin Saltar "Notas: ";
	Para indice <- 0 Hasta  tam_notas -1 Hacer
		Escribir Sin Saltar notas[indice]," ";
	FinPara
	Escribir "Nota media: ", nota_media;
	Escribir "Nota máxima", nota_max;
	Escribir "Nota mínima", nota_min;
FinProceso
