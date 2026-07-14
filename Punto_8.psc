Funcion resultado <- ValorTotalAPagar(monto, meses, interes)
	Definir resultado Como Real
	Definir i Como Entero
	resultado <- monto
	Para i <- 1 Hasta meses Con Paso 1 Hacer
		resultado <- resultado + (resultado * interes / 100)
	FinPara
FinFuncion

Algoritmo Punto8
	Definir monto, interes Como Real
	Definir meses Como Entero
	Definir total Como Real
	
	Escribir "Ingrese el monto del prestamo:"
	Leer monto
	Escribir "Ingrese el numero de meses:"
	Leer meses
	Escribir "Ingrese el interes mensual (en %):"
	Leer interes
	
	total <- ValorTotalAPagar(monto, meses, interes)
	
	Escribir "El valor total a pagar es: ", total
FinAlgoritmo