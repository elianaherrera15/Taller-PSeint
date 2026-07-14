SubProceso DescomponerEnFactores(numero)
	Definir divisor Como Entero
	divisor <- 2
	
	Escribir "Los factores primos de ", numero, " son:"
	Mientras numero > 1 Hacer
		Si numero MOD divisor = 0 Entonces
			Escribir divisor
			numero <- numero / divisor
		SiNo
			divisor <- divisor + 1
		FinSi
	FinMientras
FinSubProceso

Algoritmo Punto6
	Definir valor Como Entero
	Escribir "Ingrese un valor:"
	Leer valor
	DescomponerEnFactores(valor)
FinAlgoritmo