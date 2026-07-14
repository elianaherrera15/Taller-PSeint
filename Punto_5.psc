Funcion resultado <- MCD(a, b)
	Definir resultado Como Entero
	Definir resto Como Entero
	
	Mientras b <> 0 Hacer
		resto <- a MOD b
		a <- b
		b <- resto
	FinMientras
	
	resultado <- a
FinFuncion

Funcion resultado <- MCM(a, b)
	Definir resultado Como Entero
	resultado <- (a * b) / MCD(a, b)
FinFuncion

Algoritmo Punto5
	Definir numero, mcmActual Como Entero
	
	Escribir "Ingrese un numero (negativo para terminar):"
	Leer numero
	mcmActual <- numero
	
	Escribir "Ingrese un numero (negativo para terminar):"
	Leer numero
	
	Mientras numero >= 0 Hacer
		mcmActual <- MCM(mcmActual, numero)
		Escribir "Ingrese un numero (negativo para terminar):"
		Leer numero
	FinMientras
	
	Escribir "El MCM de los numeros leidos es: ", mcmActual
FinAlgoritmo