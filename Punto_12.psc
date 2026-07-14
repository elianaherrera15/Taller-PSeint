SubProceso ImprimirEscalera(numero)
	Definir i, j Como Entero
	
	Para i <- 1 Hasta numero Con Paso 1 Hacer
		Para j <- 1 Hasta i Con Paso 1 Hacer
			Escribir Sin Saltar "*"
		FinPara
		Escribir ""
	FinPara
FinSubProceso

Algoritmo Punto12
	Definir numero Como Entero
	Escribir "Ingrese un numero entero:"
	Leer numero
	ImprimirEscalera(numero)
FinAlgoritmo