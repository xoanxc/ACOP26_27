Proceso XAF_Examen_ACOP_EJ1
	
	// Declaración de variables
	Definir zona Como Entero;
	Definir peso, precioTotal Como Real;
	
	// Solicitud de datos al usuario
	Escribir "Introduce el peso del paquete en gramos:";
	Leer peso;
	
	// Control de peso entre 0 y 5000
	Si peso <= 0 Entonces
		Escribir "Error: El peso debe ser mayor que 0 gramos.";
	SiNo
		Si peso > 5000 Entonces
			Escribir "Error: El paquete supera el peso máximo permitido de 5 kg.";
		SiNo
			
			// Mostrar menú al usuario
			Escribir "Selecciona la zona de destino:";
			Escribir "1 - América del Norte (24 euros/g)";
			Escribir "2 - América Central (20 euros/g)";
			Escribir "3 - América del Sur (21 euros/g)";
			Escribir "4 - Europa (10 euros/g)";
			Escribir "5 - Asia (18 euros/g)";
			Leer zona;
			
			// Segun la elección del usuario, calcular precio y mostrar al usuario
			Segun zona Hacer
				1:
					precioTotal <- peso * 24;
					Escribir "El coste del envío a América del Norte es: ", precioTotal, " euros";
				2:
					precioTotal <- peso * 20;
					Escribir "El coste del envío a América Central es: ", precioTotal, " euros";
				3:
					precioTotal <- peso * 21;
					Escribir "El coste del envío a América del Sur es: ", precioTotal, " euros";
				4:
					precioTotal <- peso * 10;
					Escribir "El coste del envío a Europa es: ", precioTotal, " euros";
				5:
					precioTotal <- peso * 18;
					Escribir "El coste del envío a Asia es: ", precioTotal, " euros";
				De Otro Modo:
					Escribir "Error: Debe introducir un número entre 1 y 5.";
			FinSegun
		FinSi
	FinSi
FinProceso