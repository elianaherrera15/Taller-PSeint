Funcion suma <- SumaPrimerosPares(n)
	Definir suma, numero, i Como Entero
	suma <- 0
	
	Si n MOD 2 = 0 Entonces
		numero <- n + 2
	SiNo
		numero <- n + 1
	FinSi
	
	Para i <- 1 Hasta n Con Paso 1 Hacer
		suma <- suma + numero
		numero <- numero + 2
	FinPara
FinFuncion

Algoritmo Punto14
	Definir n, total Como Entero
	Escribir "Ingrese N:"
	Leer n
	total <- SumaPrimerosPares(n)
	Escribir "La suma es: ", total
FinAlgoritmo