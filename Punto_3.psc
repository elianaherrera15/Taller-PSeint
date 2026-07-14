Funcion res <- EsPrimo(numero)
	Definir res Como Logico
	Definir divisor Como Entero
	
	Si numero < 2 Entonces
		res <- Falso
	SiNo
		res <- Verdadero
		divisor <- 2
		Mientras divisor < numero Y res Hacer
			Si numero MOD divisor = 0 Entonces
				res <- Falso
			FinSi
			divisor <- divisor + 1
		FinMientras
	FinSi
FinFuncion

Algoritmo Punto3
	Definir numero Como Entero
	Escribir "Ingrese un numero:"
	Leer numero
	
	Si EsPrimo(numero) Entonces
		Escribir numero, " es primo"
	SiNo
		Escribir numero, " no es primo"
	FinSi
FinAlgoritmo