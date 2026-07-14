SubProceso Adivinar
	Definir numeroSecreto, intento, numeroIngresado Como Entero
	Definir acertado Como Logico
	
	numeroSecreto <- aleatorio(1,50)
	acertado <- Falso
	intento <- 1
	
	Mientras intento <= 5 Y NO acertado Hacer
		Escribir "Intento ", intento, " de 5. Ingrese un numero entre 1 y 50:"
		Leer numeroIngresado
		
		Si numeroIngresado = numeroSecreto Entonces
			Escribir "Felicidades, acertaste el numero!"
			acertado <- Verdadero
		SiNo
			Si numeroIngresado < numeroSecreto Entonces
				Escribir "El numero secreto es MAYOR"
			SiNo
				Escribir "El numero secreto es MENOR"
			FinSi
		FinSi
		
		intento <- intento + 1
	FinMientras
	
	Si NO acertado Entonces
		Escribir "Se acabaron los intentos. El numero era: ", numeroSecreto
	FinSi
FinSubProceso

Algoritmo Punto10
	Adivinar
FinAlgoritmo