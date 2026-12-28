* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198

cd "RUTA_LOCAL/Tesis/Data"

* Cargar y procesar la primera base de datos (Ingreso Solidario)
use "DPS\BD PROGRAMAS\Ingreso Solidario\IS2020_2023.dta", clear 

* Filtrar y limpiar datos
tab COBRADO
keep if COBRADO == "SI"
duplicates drop AŃO CICLO SECUENCIA_REG, force

* Crear variable auxiliar para el colapso
gen one = 1

* Colapsar los datos por AÑO y CICLO
collapse (sum) one, by(AŃO CICLO)

* Exportar los resultados a Excel
export excel using "Export\IS2020_2023_summary.xlsx", firstrow(variables) replace

* Cargar y procesar la segunda base de datos (SDIS)
use "SDIS\20231013_Dp_consulta.dta", clear 

* Filtrar las transacciones exitosas o en proceso piloto
tab estado_transaccion
keep if inlist(estado_transaccion, "EXITOSO", "Exitoso", "PAGADO", "PROCESO PILOTO")

* Eliminar duplicados
duplicates drop anio ciclo id_hogar_beneficiario , force

* Crear variable auxiliar para el colapso
gen one = 1

* Colapsar los datos por anio y ciclo
collapse (sum) one, by(anio ciclo)

* Exportar los resultados a Excel
export excel using "Export\SDIS_summary.xlsx", firstrow(variables) replace
