* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198




cd "RUTA_LOCAL/Tesis/"

use "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2020_2023.dta", clear

rename VALORPROGRAMADO VALOR_PROGRAMADO
destring VALOR_PROGRAMADO, replace
replace FECHADECOBRO = "05/23/2022" if FECHADECOBRO == "23/05/2022 4:07:00 a. m."

gen Fecha = date(FECHADECOBRO, "MDY")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

drop if year == .
keep if COBRADO == "SI"
gen one = 1 

gen one1 = 1 
ge monto1 = VALOR_PROGRAMADO

rename (PUNTAJE_SISBEN CATEGORIA_NIVEL_SISBENIV CICLODEPAGO) (grupo_sisben clasificacion_sisben ciclo)

gen GR = ""
replace GR = "_1" if strpos(clasificacion_sisben, "A") | strpos(clasificacion_sisben, "B")
replace GR = "_2" if strpos(clasificacion_sisben, "C") | strpos(clasificacion_sisben, "D")

destring grupo_sisben, replace

replace GR = "_4" if FUENTEINSCRIPCION == "SISBEN III" & grupo_sisben <= 54.86
replace GR = "_3" if FUENTEINSCRIPCION == "SISBEN III" & grupo_sisben <= 30.56
replace GR = "_5" if GR == ""


collapse (sum) one (mean) VALOR_PROGRAMADO (sd) monto1, by(year GR)


use "Data\DPS\BD PROGRAMAS\Devolución del IVA\Devolución_del_IVA_2020&2022.dta", clear

destring VALOR_PROGRAMADO, replace

gen Fecha = date(FECHA_COBRO, "DMY")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

drop if year == .
gen one = 1 
gen one1 = 1 
gen monto1 = VALOR_PROGRAMADO
keep if COBRADO == "SI" 

rename (FOCALIZADOR PUNTAJE_SISBEN3 PUNTAJE_SISBEN4 CICLO_PAGO) (FUENTEINSCRIPCION grupo_sisben clasificacion_sisben ciclo)

gen GR = ""
replace GR = "_1" if strpos(clasificacion_sisben, "A") | strpos(clasificacion_sisben, "B")
replace GR = "_2" if strpos(clasificacion_sisben, "C") | strpos(clasificacion_sisben, "D")

destring grupo_sisben, replace

replace GR = "_4" if grupo_sisben <= 54.86
replace GR = "_3" if grupo_sisben <= 30.56
replace GR = "_5" if GR == ""

collapse (sum) one (mean) VALOR_PROGRAMADO (sd) monto1, by(year GR)


*****

use "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_18_23&extra.dta", clear 

rename VALORLIQUIDADO VALOR_PROGRAMADO
destring VALOR_PROGRAMADO, replace

rename FECHACOBRO FECHA_COBRO
replace FECHA_COBRO = "" if FECHA_COBRO == " "
tab FECHA_COBRO if FECHA_COBRO == "", m
gen Fecha = date(FECHA_COBRO, "DMY")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

gen one = 1 
gen one1 = 1 
gen monto1 = VALOR_PROGRAMADO
keep if COBRADO == "SI" 

rename (FOCALIZADOR PUNTAJESISBEN NRO_PAGO) (FUENTEINSCRIPCION clasificacion_sisben ciclo)

gen GR = ""
replace GR = "_1" if strpos(clasificacion_sisben, "A") | strpos(clasificacion_sisben, "B")
replace GR = "_2" if strpos(clasificacion_sisben, "C") | strpos(clasificacion_sisben, "D")

replace clasificacion_sisben = "" if GR != ""
replace clasificacion_sisben = subinstr(clasificacion_sisben, ",", ".", .)
destring clasificacion_sisben, replace

replace GR = "_4" if clasificacion_sisben <= 54.86
replace GR = "_3" if clasificacion_sisben <= 30.56
replace GR = "_5" if GR == ""

collapse (sum) one (mean) VALOR_PROGRAMADO (sd) monto1, by(year GR)


*****

use "Data\DPS\BD PROGRAMAS\Ingreso Solidario\IS2020_2023.dta", clear 


destring VALOR_PROGRAMADO, replace

rename FECHA_ENVIADO FECHA_COBRO
replace FECHA_COBRO = "" if FECHA_COBRO == " "
tab FECHA_COBRO if FECHA_COBRO == "", m
gen Fecha = date(FECHA_COBRO, "YMD")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

gen one = 1 
gen one1 = 1 
gen monto1 = VALOR_PROGRAMADO
keep if COBRADO == "SI" 


drop if year == .

rename (FOCALIZADOR PUNTAJE_SISBEN CICLO) (FUENTEINSCRIPCION clasificacion_sisben ciclo)
gen GR = ""
replace GR = "_1" if strpos(clasificacion_sisben, "A") | strpos(clasificacion_sisben, "B")
replace GR = "_2" if strpos(clasificacion_sisben, "C") | strpos(clasificacion_sisben, "D")

replace clasificacion_sisben = "" if clasificacion_sisben == "NULL"
destring clasificacion_sisben, replace

replace GR = "_4" if clasificacion_sisben <= 54.86
replace GR = "_3" if clasificacion_sisben <= 30.56
replace GR = "_5" if GR == ""

collapse (sum) one (mean) VALOR_PROGRAMADO (sd) monto1, by(year GR)


*****

use "Data\DPS\BD PROGRAMAS\Jóvenes en acción\JeA_2018_2023.dta", clear 

destring VALOR_PROGRAMADO, replace

replace FECHA_COBRO = "" if FECHA_COBRO == " "
tab FECHA_COBRO if FECHA_COBRO == "", m
gen Fecha = date(FECHA_COBRO, "MDY")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

rename SEXO_BENEFICIARIO SEXOBENEFICIARIO
replace SEXOBENEFICIARIO = "HOMBRE" if SEXOBENEFICIARIO == "MASCULINO"
replace SEXOBENEFICIARIO = "MUJER" if SEXOBENEFICIARIO == "FEMENINO"

drop if year == .
gen one = 1 
gen one1 = 1 
gen monto1 = VALOR_PROGRAMADO
keep if COBRADO == "SI" 

rename (FOCALIZADOR PUNTAJE_SISBEN CICLO_PAGO) (FUENTEINSCRIPCION clasificacion_sisben ciclo)

gen GR = ""
replace GR = "_1" if strpos(clasificacion_sisben, "A") | strpos(clasificacion_sisben, "B")
replace GR = "_2" if strpos(clasificacion_sisben, "C") | strpos(clasificacion_sisben, "D")

replace clasificacion_sisben = "" if GR != ""
destring clasificacion_sisben, replace

replace GR = "_4" if clasificacion_sisben <= 54.86
replace GR = "_3" if clasificacion_sisben <= 30.56
replace GR = "_5" if GR == ""

collapse (sum) one (mean) VALOR_PROGRAMADO (sd) monto1, by(year GR)


cd "RUTA_LOCAL/Tesis/Data"

use "SDIS\SDIS_tx.dta", replace

rename monto_devengado VALOR_PROGRAMADO
destring VALOR_PROGRAMADO, replace

replace fecha_transaccion = "" if fecha_transaccion == "NULL"
replace fecha_dispersion = fecha_transaccion if fecha_transaccion != fecha_dispersion & fecha_transaccion != ""

rename fecha_dispersion FECHA_COBRO
replace FECHA_COBRO = "" if FECHA_COBRO == " "
tab FECHA_COBRO if FECHA_COBRO == "", m
gen Fecha = date(FECHA_COBRO, "YMD")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

drop if year == 1900

drop if estado_transaccion == "PENDIENTE" | estado_transaccion == "Pendiente "  | estado_transaccion == "Pendiente " |  estado_transaccion == "PROCESO PILOTO"

gen COBRADO = ""
replace COBRADO = "SI" if estado_transaccion == "EXITOSO" | estado_transaccion == "PAGADO" | estado_transaccion == "Exitoso"
replace COBRADO = "NO" if estado_transaccion == "EXITOSO DEVOLUCION VOLUNTARIA" | estado_transaccion == "NO COBRADO" | estado_transaccion == "No Cobrado" | estado_transaccion == "No cobrado" | estado_transaccion == "No cobrado -" | estado_transaccion == "RECHAZADO" | estado_transaccion == "Rechazado"

gen one = 1 
gen one1 = 1 
gen monto1 = VALOR_PROGRAMADO
keep if COBRADO == "SI" 

gen GR = "_1" if grupo_sisben == "1. SISBEN IV - A" | grupo_sisben ==  "1. SISBEN IV A" | grupo_sisben ==  "2. SISBEN IV - B" | grupo_sisben ==  "2. SISBEN IV B"
replace GR = "_2" if grupo_sisben == "3. SISBEN IV C"| grupo_sisben ==  "4. SISBEN IV D"
replace GR = "_3" if grupo_sisben == "5. SISBEN III <=30.56"
replace GR = "_4" if grupo_sisben == "6. SISBEN III >30.56 y <=54.86"
replace GR = "_5" if grupo_sisben == "7. NO PRIORIZADOS"
replace GR = "_5" if GR == ""

collapse (sum) one (mean) VALOR_PROGRAMADO (sd) monto1, by(year GR)
