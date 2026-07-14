Funcion caracter <- ValorACaracter(valor)
	Definir caracter Como Caracter
	Segun valor Hacer
		0: caracter <- "0"
		1: caracter <- "1"
		2: caracter <- "2"
		3: caracter <- "3"
		4: caracter <- "4"
		5: caracter <- "5"
		6: caracter <- "6"
		7: caracter <- "7"
		8: caracter <- "8"
		9: caracter <- "9"
		10: caracter <- "A"
		11: caracter <- "B"
		12: caracter <- "C"
		13: caracter <- "D"
		14: caracter <- "E"
		15: caracter <- "F"
	FinSegun
FinFuncion

Funcion valor <- CaracterAValor(caracter)
	Definir valor Como Entero
	Segun caracter Hacer
		"0": valor <- 0
		"1": valor <- 1
		"2": valor <- 2
		"3": valor <- 3
		"4": valor <- 4
		"5": valor <- 5
		"6": valor <- 6
		"7": valor <- 7
		"8": valor <- 8
		"9": valor <- 9
		"A": valor <- 10
		"B": valor <- 11
		"C": valor <- 12
		"D": valor <- 13
		"E": valor <- 14
		"F": valor <- 15
	FinSegun
FinFuncion

Funcion resultado <- DecimalABase(numero, base)
	Definir resultado Como Caracter
	Definir residuo Como Entero
	resultado <- ""
	
	Si numero = 0 Entonces
		resultado <- "0"
	SiNo
		Mientras numero > 0 Hacer
			residuo <- numero MOD base
			resultado <- ValorACaracter(residuo) + resultado
			numero <- (numero - residuo) / base
		FinMientras
	FinSi
FinFuncion

Funcion resultado <- BaseADecimal(cadena, base)
	Definir resultado Como Entero
	Definir i Como Entero
	Definir caracter Como Caracter
	resultado <- 0
	
	Para i <- 1 Hasta Longitud(cadena) Con Paso 1 Hacer
		caracter <- SubCadena(cadena, i, i)
		resultado <- resultado * base + CaracterAValor(caracter)
	FinPara
FinFuncion

Algoritmo Punto1
	Definir opcion Como Entero
	Definir numero, resultadoNumero Como Entero
	Definir cadena Como Caracter
	Definir continuar Como Logico
	
	continuar <- Verdadero
	
	Mientras continuar Hacer
		Escribir ""
		Escribir "===== MENU CONVERSION DE BASES ====="
		Escribir "1. Decimal a Octal"
		Escribir "2. Decimal a Binario"
		Escribir "3. Decimal a Hexadecimal"
		Escribir "4. Binario a Decimal"
		Escribir "5. Binario a Octal"
		Escribir "6. Binario a Hexadecimal"
		Escribir "7. Octal a Binario"
		Escribir "8. Octal a Decimal"
		Escribir "9. Octal a Hexadecimal"
		Escribir "0. Salir"
		Escribir "Elija una opcion:"
		Leer opcion
		
		Segun opcion Hacer
			1:
				Escribir "Ingrese el numero decimal:"
				Leer numero
				Escribir "Resultado en octal: ", DecimalABase(numero, 8)
			2:
				Escribir "Ingrese el numero decimal:"
				Leer numero
				Escribir "Resultado en binario: ", DecimalABase(numero, 2)
			3:
				Escribir "Ingrese el numero decimal:"
				Leer numero
				Escribir "Resultado en hexadecimal: ", DecimalABase(numero, 16)
			4:
				Escribir "Ingrese el numero binario:"
				Leer cadena
				Escribir "Resultado en decimal: ", BaseADecimal(cadena, 2)
			5:
				Escribir "Ingrese el numero binario:"
				Leer cadena
				resultadoNumero <- BaseADecimal(cadena, 2)
				Escribir "Resultado en octal: ", DecimalABase(resultadoNumero, 8)
			6:
				Escribir "Ingrese el numero binario:"
				Leer cadena
				resultadoNumero <- BaseADecimal(cadena, 2)
				Escribir "Resultado en hexadecimal: ", DecimalABase(resultadoNumero, 16)
			7:
				Escribir "Ingrese el numero octal:"
				Leer cadena
				resultadoNumero <- BaseADecimal(cadena, 8)
				Escribir "Resultado en binario: ", DecimalABase(resultadoNumero, 2)
			8:
				Escribir "Ingrese el numero octal:"
				Leer cadena
				Escribir "Resultado en decimal: ", BaseADecimal(cadena, 8)
			9:
				Escribir "Ingrese el numero octal:"
				Leer cadena
				resultadoNumero <- BaseADecimal(cadena, 8)
				Escribir "Resultado en hexadecimal: ", DecimalABase(resultadoNumero, 16)
			0:
				continuar <- Falso
				Escribir "Saliendo..."
			De Otro Modo:
				Escribir "Opcion invalida"
		FinSegun
	FinMientras
FinAlgoritmo