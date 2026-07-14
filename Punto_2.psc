Funcion res <- EsImpar(numero)
	Definir res Como Logico
	res <- (numero MOD 2 <> 0)
FinFuncion

Funcion total <- ContarImparesAscendentes
	Definir numero, anterior, total Como Entero
	total <- 0
	
	Escribir "Ingrese un numero:"
	Leer numero
	anterior <- numero
	
	Si EsImpar(numero) Entonces
		total <- total + 1
	FinSi
	
	Escribir "Ingrese un numero:"
	Leer numero
	
	Mientras numero >= anterior Hacer
		Si EsImpar(numero) Entonces
			total <- total + 1
		FinSi
		anterior <- numero
		Escribir "Ingrese un numero:"
		Leer numero
	FinMientras
FinFuncion

Algoritmo Punto2
	Definir totalImpares Como Entero
	totalImpares <- ContarImparesAscendentes
	Escribir "Cantidad de numeros impares en la secuencia ascendente: ", totalImpares
FinAlgoritmo