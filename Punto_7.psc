Funcion resultado <- Factorial(n)
	Definir resultado Como Real
	Definir i Como Entero
	resultado <- 1
	Para i <- 2 Hasta n Con Paso 1 Hacer
		resultado <- resultado * i
	FinPara
FinFuncion

Funcion resultado <- Combinacion(n, r)
	Definir resultado Como Real
	resultado <- Factorial(n) / (Factorial(r) * Factorial(n - r))
FinFuncion

Funcion resultado <- Permutacion(n, r)
	Definir resultado Como Real
	resultado <- Factorial(n) / Factorial(n - r)
FinFuncion

Algoritmo Punto7
	Definir primero, segundo Como Entero
	Definir comb, perm Como Real
	
	Escribir "Ingrese el primer numero:"
	Leer primero
	Escribir "Ingrese el segundo numero:"
	Leer segundo
	
	comb <- Combinacion(primero, segundo)
	perm <- Permutacion(primero, segundo)
	
	Escribir "Combinacion: ", comb
	Escribir "Permutacion: ", perm
FinAlgoritmo