Funcion res <- EsBisiesto(anio)
	Definir res Como Logico
	res <- (anio MOD 4 = 0 Y anio MOD 100 <> 0) O (anio MOD 400 = 0)
FinFuncion

Funcion dias <- DiasDelMes(mes, anio)
	Definir dias Como Entero
	Segun mes Hacer
		1,3,5,7,8,10,12:
			dias <- 31
		4,6,9,11:
			dias <- 30
		2:
			Si EsBisiesto(anio) Entonces
				dias <- 29
			SiNo
				dias <- 28
			FinSi
		De Otro Modo:
			dias <- 0
	FinSegun
FinFuncion

Funcion valida <- EsFechaValida(dia, mes, anio)
	Definir valida Como Logico
	valida <- Verdadero
	
	Si anio <= 0 Entonces
		valida <- Falso
	SiNo
		Si mes < 1 O mes > 12 Entonces
			valida <- Falso
		SiNo
			Si dia < 1 O dia > DiasDelMes(mes, anio) Entonces
				valida <- Falso
			FinSi
		FinSi
	FinSi
FinFuncion

Funcion nombre <- NombreMes(mes)
	Definir nombre Como Caracter
	Segun mes Hacer
		1: nombre <- "enero"
		2: nombre <- "febrero"
		3: nombre <- "marzo"
		4: nombre <- "abril"
		5: nombre <- "mayo"
		6: nombre <- "junio"
		7: nombre <- "julio"
		8: nombre <- "agosto"
		9: nombre <- "septiembre"
		10: nombre <- "octubre"
		11: nombre <- "noviembre"
		12: nombre <- "diciembre"
	FinSegun
FinFuncion

Algoritmo Punto13
	Definir dia, mes, anio Como Entero
	
	Escribir "Ingrese el dia:"
	Leer dia
	Escribir "Ingrese el mes:"
	Leer mes
	Escribir "Ingrese el anio:"
	Leer anio
	
	Si EsFechaValida(dia, mes, anio) Entonces
		Escribir dia, " de ", NombreMes(mes), " de ", anio
	SiNo
		Escribir "Error: fecha invalida"
	FinSi
FinAlgoritmo