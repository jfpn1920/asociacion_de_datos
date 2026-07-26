Algoritmo asociacion_de_datos
	Definir opcion, totalAsociaciones, i, j, idBuscar, siguienteID Como Entero
	Definir encontrado Como Logico
	Definir id, semestre, creditos Como Entero
	Definir estudiante, materia, codigoMateria, profesor, horario, estado, observacion Como Cadena
	Dimension id[100]
	Dimension estudiante[100]
	Dimension materia[100]
	Dimension codigoMateria[100]
	Dimension profesor[100]
	Dimension semestre[100]
	Dimension creditos[100]
	Dimension horario[100]
	Dimension estado[100]
	Dimension observacion[100]
	totalAsociaciones <- 0
	siguienteID <- 1
	//----------------------------------------//
	//--|menu_principal_asociacion_de_datos|--//
	//----------------------------------------//
	Repetir
		Escribir "menu principal asociacion de datos"
		Escribir "1) registrar asociacion"
		Escribir "2) editar asociacion"
		Escribir "3) eliminar asociacion"
		Escribir "4) buscar asociacion"
		Escribir "5) listar asociaciones"
		Escribir "6) ver detalles de la asociacion"
		Escribir "7) mostrar estadisticas"
		Escribir "8) salir"
		Escribir "seleccione una opcion:"
		Leer opcion
		Segun opcion Hacer
			//--------------------------------//
			//--|registrar_asociacion_datos|--//
			//--------------------------------//
			1:
				Escribir "registrar asociacion de datos"
				Si totalAsociaciones >= 100 Entonces
					Escribir "no se pueden registrar mas asociaciones."
				SiNo
					id[totalAsociaciones + 1] <- siguienteID
					siguienteID <- siguienteID + 1
					Escribir "ingrese el nombre del estudiante:"
					Leer estudiante[totalAsociaciones + 1]
					Escribir "ingrese el nombre de la materia:"
					Leer materia[totalAsociaciones + 1]
					Escribir "ingrese el codigo de la materia:"
					Leer codigoMateria[totalAsociaciones + 1]
					Escribir "ingrese el nombre del profesor:"
					Leer profesor[totalAsociaciones + 1]
					Escribir "ingrese la cantidad de creditos:"
					Leer creditos[totalAsociaciones + 1]
					Escribir "ingrese el semestre:"
					Leer semestre[totalAsociaciones + 1]
					Escribir "ingrese el horario:"
					Leer horario[totalAsociaciones + 1]
					Escribir "ingrese el estado (activo/en curso/finalizado/cancelado):"
					Leer estado[totalAsociaciones + 1]
					Escribir "ingrese una observacion:"
					Leer observacion[totalAsociaciones + 1]
					totalAsociaciones <- totalAsociaciones + 1
					Escribir "asociacion de datos registrada correctamente."
				FinSi
			//-----------------------------//
			//--|editar_asociacion_datos|--//
			//-----------------------------//
			2:
				Escribir "editar asociacion de datos"
				Si totalAsociaciones = 0 Entonces
					Escribir "no hay asociaciones registradas."
				SiNo
					Escribir "datos registrados a editar"
					Para i <- 1 Hasta totalAsociaciones Hacer
						Escribir id[i]," | ",estudiante[i]," | ",materia[i]," | ",codigoMateria[i]," | ",profesor[i]," | ",creditos[i]," | ",semestre[i]," | ",horario[i]," | ",estado[i]," | ",observacion[i]
					FinPara
					Escribir "ingrese el id de la asociacion:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalAsociaciones Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "nuevo nombre del estudiante:"
							Leer estudiante[i]
							Escribir "nuevo nombre de la materia:"
							Leer materia[i]
							Escribir "nuevo codigo de la materia:"
							Leer codigoMateria[i]
							Escribir "nuevo nombre del profesor:"
							Leer profesor[i]
							Escribir "nueva cantidad de creditos:"
							Leer creditos[i]
							Escribir "nuevo semestre:"
							Leer semestre[i]
							Escribir "nuevo horario:"
							Leer horario[i]
							Escribir "nuevo estado (activo/en curso/finalizado/cancelado):"
							Leer estado[i]
							Escribir "nueva observacion:"
							Leer observacion[i]
							Escribir "asociacion de datos editada correctamente."
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontro una asociacion con ese id."
					FinSi
				FinSi
			//-------------------------------//
			//--|eliminar_asociacion_datos|--//
			//-------------------------------//
			3:
				Escribir "eliminar asociacion de datos"
				Si totalAsociaciones = 0 Entonces
					Escribir "no hay asociaciones registradas."
				SiNo
					Escribir "datos registrados a eliminar"
					Para i <- 1 Hasta totalAsociaciones Hacer
						Escribir id[i]," | ",estudiante[i]," | ",materia[i]," | ",codigoMateria[i]," | ",profesor[i]," | ",creditos[i]," | ",semestre[i]," | ",horario[i]," | ",estado[i]," | ",observacion[i]
					FinPara
					Escribir "ingrese el id de la asociacion:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalAsociaciones Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Si i < totalAsociaciones Entonces
								Para j <- i Hasta totalAsociaciones - 1 Hacer
									id[j] <- id[j + 1]
									estudiante[j] <- estudiante[j + 1]
									materia[j] <- materia[j + 1]
									codigoMateria[j] <- codigoMateria[j + 1]
									profesor[j] <- profesor[j + 1]
									creditos[j] <- creditos[j + 1]
									semestre[j] <- semestre[j + 1]
									horario[j] <- horario[j + 1]
									estado[j] <- estado[j + 1]
									observacion[j] <- observacion[j + 1]
								FinPara
							FinSi
							totalAsociaciones <- totalAsociaciones - 1
							Escribir "asociacion de datos eliminada correctamente."
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontro una asociacion con ese id."
					FinSi
				FinSi
			//-----------------------------//
			//--|buscar_asociacion_datos|--//
			//-----------------------------//
			4:
				Escribir "buscar asociacion de datos"
				Si totalAsociaciones = 0 Entonces
					Escribir "no hay asociaciones registradas."
				SiNo
					Escribir "ingrese el id de la asociacion:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalAsociaciones Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "datos encontrados"
							Escribir "id: ",id[i]
							Escribir "estudiante: ",estudiante[i]
							Escribir "materia: ",materia[i]
							Escribir "codigo de materia: ",codigoMateria[i]
							Escribir "profesor: ",profesor[i]
							Escribir "creditos: ",creditos[i]
							Escribir "semestre: ",semestre[i]
							Escribir "horario: ",horario[i]
							Escribir "estado: ",estado[i]
							Escribir "observacion: ",observacion[i]
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontro una asociacion con ese id."
					FinSi
				FinSi
			//-------------------------------//
			//--|listar_asociaciones_datos|--//
			//-------------------------------//
			5:
				Escribir "listar asociaciones de datos"
				Si totalAsociaciones = 0 Entonces
					Escribir "no hay asociaciones registradas."
				SiNo
					Escribir "datos registrados"
					Para i <- 1 Hasta totalAsociaciones Hacer
						Escribir id[i]," | ",estudiante[i]," | ",materia[i]," | ",codigoMateria[i]," | ",profesor[i]," | ",creditos[i]," | ",semestre[i]," | ",horario[i]," | ",estado[i]," | ",observacion[i]
					FinPara
				FinSi
			//-----------------------------------//
			//--|ver_detalles_asociacion_datos|--//
			//-----------------------------------//
			6:
				Escribir "ver detalles de la asociacion de datos"
				Si totalAsociaciones = 0 Entonces
					Escribir "no hay asociaciones registradas."
				SiNo
					Escribir "ingrese el id de la asociacion:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalAsociaciones Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "detalles de la asociacion de datos"
							Escribir "id: ",id[i]
							Escribir "estudiante: ",estudiante[i]
							Escribir "materia: ",materia[i]
							Escribir "codigo de materia: ",codigoMateria[i]
							Escribir "profesor: ",profesor[i]
							Escribir "creditos: ",creditos[i]
							Escribir "semestre: ",semestre[i]
							Escribir "horario: ",horario[i]
							Escribir "estado: ",estado[i]
							Escribir "observacion: ",observacion[i]
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontro una asociacion con ese id."
					FinSi
				FinSi
			//--------------------------//
			//--|mostrar_estadisticas|--//
			//--------------------------//
			7:
				Escribir "mostrar estadisticas"
				Si totalAsociaciones = 0 Entonces
					Escribir "no hay asociaciones registradas."
				SiNo
					totalActivos <- 0
					totalEnCurso <- 0
					totalFinalizados <- 0
					totalCancelados <- 0
					totalCreditos <- 0
					Para i <- 1 Hasta totalAsociaciones Hacer
						totalCreditos <- totalCreditos + creditos[i]
						Si estado[i] = "activo" Entonces
							totalActivos <- totalActivos + 1
						FinSi
						Si estado[i] = "en curso" Entonces
							totalEnCurso <- totalEnCurso + 1
						FinSi
						Si estado[i] = "finalizado" Entonces
							totalFinalizados <- totalFinalizados + 1
						FinSi
						Si estado[i] = "cancelado" Entonces
							totalCancelados <- totalCancelados + 1
						FinSi
					FinPara
					promedioCreditos <- totalCreditos / totalAsociaciones
					Escribir "estadisticas de asociacion de datos"
					Escribir "total de asociaciones: ",totalAsociaciones
					Escribir "total de creditos: ",totalCreditos
					Escribir "promedio de creditos: ",promedioCreditos
					Escribir "asociaciones activas: ",totalActivos
					Escribir "asociaciones en curso: ",totalEnCurso
					Escribir "asociaciones finalizadas: ",totalFinalizados
					Escribir "asociaciones canceladas: ",totalCancelados
				FinSi
			//------------------------------//
			//--|salir_deL_menu_principal|--//
			//------------------------------//
			8:
				Escribir "gracias por utilizar asociacion de datos."
			De Otro Modo:
				Escribir "opcion no valida."
		FinSegun
	Hasta Que opcion = 8
FinAlgoritmo