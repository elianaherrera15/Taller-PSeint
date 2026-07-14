Funcion contador <- ContarUnos
	Definir contador, i, dado Como Entero
	contador <- 0
	
	Para i <- 1 Hasta 50 Con Paso 1 Hacer
		dado <- aleatorio(1,6)
		Si dado = 1 Entonces
			contador <- contador + 1
		FinSi
	FinPara
FinFuncion

Algoritmo Punto11
	Definir veces Como Entero
	veces <- ContarUnos
	Escribir "El numero 1 salio ", veces, " veces en 50 lanzamientos"
FinAlgoritmo