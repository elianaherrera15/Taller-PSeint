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

Algoritmo Punto4
	Definir numero, mcdActual Como Entero
	
	Escribir "Ingrese un numero (negativo para terminar):"
	Leer numero
	mcdActual <- numero
	
	Escribir "Ingrese un numero (negativo para terminar):"
	Leer numero
	
	Mientras numero >= 0 Hacer
		mcdActual <- MCD(mcdActual, numero)
		Escribir "Ingrese un numero (negativo para terminar):"
		Leer numero
	FinMientras
	
	Escribir "El MCD de los numeros leidos es: ", mcdActual
FinAlgoritmo