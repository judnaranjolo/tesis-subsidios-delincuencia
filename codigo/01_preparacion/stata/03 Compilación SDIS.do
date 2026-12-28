* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198

* revisión de la información de SDIS que no cuenta con upz.
* Estos datos se van a pasar por el georreferenciador de IDECA
cd "RUTA_LOCAL/Tesis/Data"
import delimited "SDIS\20231013_Dp_consulta.csv", clear

keep if nombre_upz == ""
keep if direccion != ""
collapse (first) nombre_localidad, by(direccion )

save "SDIS\SDIS_dir_noGeo.dta", replace





* hacia una nueva versión. 

cd "RUTA_LOCAL/Tesis/Data"

use "SDIS\Update 2024\20230227_BM_SDIS_Ciclo1.dta", clear

rename (RSH_Coord_x_manual_rec RSH_Coord_y_manual_rec RSH_id_hogar) (latitud longitud rsh_id_hogar)
collapse (first) latitud longitud , by(rsh_id_hogar)
keep rsh_id_hogar latitud longitud 
order rsh_id_hogar longitud latitud  

duplicates report rsh_id_hogar

save "SDIS\Update 2024\id_hogar&Geo_1.dta", replace

use "SDIS\Update 2024\20240113 Beneficiarios IMG 2023 con georeferenciación.dta", clear

gsort rsh_id_hogar -ciclo
collapse (first) latitud longitud , by(rsh_id_hogar)
keep rsh_id_hogar latitud longitud
order rsh_id_hogar longitud latitud
drop if longitud == "NULL"
replace longitud = subinstr(longitud, ",", ".", .)
replace latitud = subinstr(latitud, ",", ".", .)
destring longitud latitud, replace
duplicates report rsh_id_hogar

save "SDIS\Update 2024\id_hogar&Geo_2.dta", replace


use "SDIS\Update 2024\20240107h1400_BM_SDIS_Ciclo012024.dta", clear

keep RSH_id_hogar RSH_Coord_x_manual_rec RSH_Coord_y_manual_rec

rename (RSH_id_hogar RSH_Coord_x_manual_rec RSH_Coord_y_manual_rec) (rsh_id_hogar latitud longitud)
collapse (first) latitud longitud , by(rsh_id_hogar)
keep rsh_id_hogar latitud longitud 
order rsh_id_hogar longitud latitud 
destring longitud latitud, replace
duplicates report rsh_id_hogar

save "SDIS\Update 2024\id_hogar&Geo_3.dta", replace


clear all 
append using "SDIS\Update 2024\id_hogar&Geo_1.dta"
gen fuente = 1
append using "SDIS\Update 2024\id_hogar&Geo_2.dta"
replace fuente = 2 if fuente == .
append using "SDIS\Update 2024\id_hogar&Geo_3.dta"
replace fuente = 3 if fuente == .

collapse (first) latitud longitud , by(rsh_id_hogar)

save "SDIS\Update 2024\id_hogar&Geo.dta", replace

* Version 2: recuperar direcciones vs geocode

cd "RUTA_LOCAL/Tesis/Data"

use "SDIS\Update 2024\20230227_BM_SDIS_Ciclo1.dta", clear

rename (RSH_Coord_x_manual_rec RSH_Coord_y_manual_rec RSH_dir_vivienda) (latitud longitud RSH_dir_vivienda)
collapse (first) latitud longitud , by(RSH_dir_vivienda)
keep RSH_dir_vivienda latitud longitud 
order RSH_dir_vivienda longitud latitud  

duplicates report RSH_dir_vivienda

save "SDIS\Update 2024\dir&Geo_1.dta", replace

use "SDIS\Update 2024\20240107h1400_BM_SDIS_Ciclo012024.dta", clear

keep RSH_dir_vivienda RSH_Coord_x_manual_rec RSH_Coord_y_manual_rec

rename (RSH_dir_vivienda RSH_Coord_x_manual_rec RSH_Coord_y_manual_rec) (RSH_dir_vivienda latitud longitud)
collapse (first) latitud longitud , by(RSH_dir_vivienda)
keep RSH_dir_vivienda latitud longitud 
order RSH_dir_vivienda longitud latitud 
destring longitud latitud, replace
duplicates report RSH_dir_vivienda

save "SDIS\Update 2024\dir&Geo_2.dta", replace


clear all 
append using "SDIS\Update 2024\dir&Geo_1.dta"
gen fuente = 1
append using "SDIS\Update 2024\dir&Geo_2.dta"
replace fuente = 2 if fuente == .

collapse (first) latitud longitud , by(RSH_dir_vivienda)

save "SDIS\Update 2024\dir&Geo.dta", replace


* cruce id beneficiarios vs geocode

cd "RUTA_LOCAL/Tesis/Data"

import delimited "SDIS\20231013_Dp_consulta.csv", clear stringcols(_all)
save "SDIS\20231013_Dp_consulta.dta", replace


use "SDIS\20231013_Dp_consulta.dta", clear

keep direccion nombre_localidad nombre_upz id_hogar_beneficiario
rename id_hogar_beneficiario rsh_id_hogar
collapse (first) direccion nombre_localidad nombre_upz, by(rsh_id_hogar)

merge m:1 rsh_id_hogar using "SDIS\Update 2024\id_hogar&Geo.dta", gen(mrg_Hog_geo)
drop if mrg_Hog_geo == 2

gen RSH_dir_vivienda = ustrtrim(direccion)
merge m:1 RSH_dir_vivienda using "SDIS\Update 2024\dir&Geo.dta", gen(mrg_dir_geo) update 
drop if mrg_dir_geo == 2
 
keep rsh_id_hogar RSH_dir_vivienda nombre_localidad nombre_upz latitud longitud
order rsh_id_hogar RSH_dir_vivienda nombre_localidad nombre_upz latitud longitud
 
save "SDIS\SDIS_HOG_DIR_GEO.dta", replace

 
/*
hasta acá llega una primera parte del codigo donde se compilan las direcciones y geocodificacioens.

luego de esto va el proceso en python "002 join geof to unidades geog.ipynb"
*/ 
 
 
cd "RUTA_LOCAL/Tesis/Data"

 
import delimited "Direcciones\final_sdis.csv", stringcols(_all) clear
rename v25 nm_upz
keep rsh_id_hogar rsh_dir_vivienda nombre_localidad nombre_upz cod_dane_a setu_ccnct secu_ccnct nm_upz cod_upz

replace rsh_id_hogar = subinstr(rsh_id_hogar, "|", "", .)
replace rsh_id_hogar = subinstr(rsh_id_hogar, ",", "", .)
replace rsh_id_hogar = substr(rsh_id_hogar, 1, strpos(rsh_id_hogar, "E+") - 1) if strpos(rsh_id_hogar, "E+") > 0

duplicates drop rsh_id_hogar rsh_dir_vivienda nombre_localidad nombre_upz cod_dane_a setu_ccnct secu_ccnct nm_upz cod_upz, force
sort rsh_id_hogar
replace rsh_id_hogar = "SDIS" + string(_n) if missing(rsh_id_hogar)

save "Direcciones\final_sdis.dta", replace

keep rsh_dir_vivienda cod_dane_a setu_ccnct secu_ccnct nm_upz cod_upz
drop if rsh_dir_vivienda == ""

collapse (first) cod_dane_a setu_ccnct secu_ccnct nm_upz cod_upz, by(rsh_dir_vivienda)

save "Direcciones\final_sdis_dir.dta", replace

import delimited "Direcciones\final_dps.csv", stringcols(_all) clear
rename nombre_upz nm_upz
keep id direccion_or cod_dane_a setu_ccnct secu_ccnct nm_upz cod_upz

collapse (first) cod_dane_a setu_ccnct secu_ccnct nm_upz cod_upz, by(direccion_or)
rename direccion_or rsh_dir_vivienda

save "Direcciones\final_dps_dir1.dta", replace
 
 
import delimited "Direcciones\final_dps.csv", stringcols(_all) clear
rename nombre_upz nm_upz
keep id direccion cod_dane_a setu_ccnct secu_ccnct nm_upz cod_upz

collapse (first) cod_dane_a setu_ccnct secu_ccnct nm_upz cod_upz, by(direccion)
rename direccion rsh_dir_vivienda

save "Direcciones\final_dps_dir2.dta", replace

 
 
*import delimited "SDIS\20231013_Dp_consulta.csv", clear
*save "SDIS\20231013_Dp_consulta.dta", replace

use "SDIS\20231013_Dp_consulta.dta", clear

replace id_hogar_beneficiario = subinstr(id_hogar_beneficiario, "|", "", .)
replace id_hogar_beneficiario = subinstr(id_hogar_beneficiario, ",", "", .)
replace id_hogar_beneficiario = substr(id_hogar_beneficiario, 1, strpos(id_hogar_beneficiario, "E+") - 1) if strpos(id_hogar_beneficiario, "E+") > 0

rename id_hogar_beneficiario rsh_id_hogar
merge m:1 rsh_id_hogar using "Direcciones/final_sdis.dta", gen(mrg_idH)
drop if mrg_idH == 2

rename (direccion rsh_dir_vivienda) (rsh_dir_vivienda rsh_dir_vivienda_idH)

replace rsh_dir_vivienda = ustrtrim(rsh_dir_vivienda)
generate str name_string = rsh_dir_vivienda
replace rsh_dir_vivienda = ""
compress rsh_dir_vivienda
replace rsh_dir_vivienda = name_string
drop name_string
describe rsh_dir_vivienda

merge m:1 rsh_dir_vivienda using "Direcciones/final_sdis_dir.dta", gen(mrg_Dr1) update
drop if mrg_Dr1 == 2

merge m:1 rsh_dir_vivienda using "Direcciones/final_dps_dir1.dta", gen(mrg_Dr2) update
drop if mrg_Dr2 == 2

merge m:1 rsh_dir_vivienda using "Direcciones/final_dps_dir2.dta", gen(mrg_Dr3) update
drop if mrg_Dr3 == 2

tab mrg_idH

**# Bookmark #1
save "SDIS\20231013_Dp_consulta_temp.dta", replace
use "SDIS\20231013_Dp_consulta_temp.dta", clear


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

drop if estado_transaccion == "PENDIENTE" | estado_transaccion == "Pendiente "  | estado_transaccion == "Pendiente " |  estado_transaccion == "PROCESO PILOTO"

gen COBRADO = ""
replace COBRADO = "SI" if estado_transaccion == "EXITOSO" | estado_transaccion == "PAGADO" | estado_transaccion == "Exitoso"
replace COBRADO = "NO" if estado_transaccion == "EXITOSO DEVOLUCION VOLUNTARIA" | estado_transaccion == "NO COBRADO" | estado_transaccion == "No Cobrado" | estado_transaccion == "No cobrado" | estado_transaccion == "No cobrado -" | estado_transaccion == "RECHAZADO" | estado_transaccion == "Rechazado"

keep if COBRADO == "SI"
drop estado_transaccion

gen one = 1 
drop if year == 1900

rename genero_beneficiario SEXOBENEFICIARIO
replace SEXOBENEFICIARIO = "HOMBRE" if SEXOBENEFICIARIO == "Hombre" 
replace SEXOBENEFICIARIO = "MUJER" if SEXOBENEFICIARIO == "Mujer"
replace SEXOBENEFICIARIO = "NA" if SEXOBENEFICIARIO == "Prefiero no decirlo"

preserve
keep one VALOR_PROGRAMADO year month day SEXOBENEFICIARIO
collapse (sum) one VALOR_PROGRAMADO, by(year month day SEXOBENEFICIARIO)
save "SDIS\SDIS_Collapse\SDIS_IMG_tsex_OM.dta", replace
restore

replace nombre_upz = upper(nombre_upz)
replace nombre_upz = strtrim(nombre_upz)
replace nombre_upz = subinstr(nombre_upz, "  ", " ", .)

replace cod_upz = "UPZ34" if nombre_upz =="20 DE JULIO" & cod_upz == ""
replace cod_upz = "UPZ116" if nombre_upz =="ALAMOS" & cod_upz == ""
replace cod_upz = "UPZ59" if nombre_upz =="ALFONSO LOPEZ" & cod_upz == ""
replace cod_upz = "UPZ44" if nombre_upz =="AMERICAS" & cod_upz == ""
replace cod_upz = "UPZ49" if nombre_upz =="APOGEO" & cod_upz == ""
replace cod_upz = "UPZ65" if nombre_upz =="ARBORIZADORA" & cod_upz == ""
replace cod_upz = "UPZ113" if nombre_upz =="BAVARIA" & cod_upz == ""
replace cod_upz = "UPZ72" if nombre_upz =="BOLIVIA" & cod_upz == ""
replace cod_upz = "UPZ85" if nombre_upz =="BOSA CENTRAL" & cod_upz == ""
replace cod_upz = "UPZ84" if nombre_upz =="BOSA OCCIDENTAL" & cod_upz == ""
replace cod_upz = "UPZ30" if nombre_upz =="BOYACA REAL" & cod_upz == ""
replace cod_upz = "UPZ18" if nombre_upz =="BRITALIA" & cod_upz == ""
replace cod_upz = "UPZ79" if nombre_upz =="CALANDAIMA" & cod_upz == ""
replace cod_upz = "UPZ115" if nombre_upz =="CAPELLANIA" & cod_upz == ""
replace cod_upz = "UPZ45" if nombre_upz =="CARVAJAL" & cod_upz == ""
replace cod_upz = "UPZ23" if nombre_upz =="CASA BLANCA SUBA" & cod_upz == ""
replace cod_upz = "UPZ23" if nombre_upz =="CASABLANCA SUBA" & cod_upz == ""
replace cod_upz = "UPZ46" if nombre_upz =="CASTILLA" & cod_upz == ""
replace cod_upz = "UPZ99" if nombre_upz =="CHAPINERO" & cod_upz == ""
replace cod_upz = "UPZ97" if nombre_upz =="CHICO LAGO" & cod_upz == ""
replace cod_upz = "UPZ35" if nombre_upz =="CIUDAD JARDIN" & cod_upz == ""
replace cod_upz = "UPZ40" if nombre_upz =="CIUDAD MONTES" & cod_upz == ""
replace cod_upz = "UPZ109" if nombre_upz =="CIUDAD SALITRE ORIENTAL" & cod_upz == ""
replace cod_upz = "UPZ61" if nombre_upz =="CIUDAD USME" & cod_upz == ""
replace cod_upz = "UPZ58" if nombre_upz =="COMUNEROS" & cod_upz == ""
replace cod_upz = "UPZ80" if nombre_upz =="CORABASTOS" & cod_upz == ""
replace cod_upz = "UPZ15" if nombre_upz =="COUNTRY CLUB" & cod_upz == ""
replace cod_upz = "UPZ56" if nombre_upz =="DANUBIO" & cod_upz == ""
replace cod_upz = "UPZ55" if nombre_upz =="DIANA TURBAY" & cod_upz == ""
replace cod_upz = "UPZ22" if nombre_upz =="DOCE DE OCTUBRE" & cod_upz == ""
replace cod_upz = "UPZ22" if nombre_upz =="12 DE OCTUBRE" & cod_upz == ""
replace cod_upz = "UPZ63" if nombre_upz =="EL MOCHUELO" & cod_upz == ""
replace cod_upz = "UPZ86" if nombre_upz =="EL PORVENIR" & cod_upz == ""
replace cod_upz = "UPZ19" if nombre_upz =="EL PRADO" & cod_upz == ""
replace cod_upz = "UPZ88" if nombre_upz =="EL REFUGIO" & cod_upz == ""
replace cod_upz = "UPZ28" if nombre_upz =="EL RINCON" & cod_upz == ""
replace cod_upz = "UPZ68" if nombre_upz =="EL TESORO" & cod_upz == ""
replace cod_upz = "UPZ74" if nombre_upz =="ENGATIVA" & cod_upz == ""
replace cod_upz = "UPZ75" if nombre_upz =="FONTIBON" & cod_upz == ""
replace cod_upz = "UPZ76" if nombre_upz =="FONTIBON-SAN PABLO" & cod_upz == ""
replace cod_upz = "UPZ76" if nombre_upz =="FONTIBON SAN PABLO" & cod_upz == ""
replace cod_upz = "UPZ100" if nombre_upz =="GALERIAS" & cod_upz == ""
replace cod_upz = "UPZ73" if nombre_upz =="GARCES NAVAS" & cod_upz == ""
replace cod_upz = "UPZ81" if nombre_upz =="GRAN BRITALIA" & cod_upz == ""
replace cod_upz = "UPZ57" if nombre_upz =="GRAN YOMASA" & cod_upz == ""
replace cod_upz = "UPZ112" if nombre_upz =="GRANJAS DE TECHO" & cod_upz == ""
replace cod_upz = "UPZ69" if nombre_upz =="ISMAEL PERDOMO" & cod_upz == ""
replace cod_upz = "UPZ105" if nombre_upz =="JARDIN BOTANICO" & cod_upz == ""
replace cod_upz = "UPZ70" if nombre_upz =="JERUSALEM" & cod_upz == ""
replace cod_upz = "UPZ70" if nombre_upz =="JERUSALEN" & cod_upz == ""
replace cod_upz = "UPZ47" if nombre_upz =="KENNEDY CENTRAL" & cod_upz == ""
replace cod_upz = "UPZ20" if nombre_upz =="LA ALHAMBRA" & cod_upz == ""
replace cod_upz = "UPZ94" if nombre_upz =="LA CANDELARIA" & cod_upz == ""
replace cod_upz = "UPZ106" if nombre_upz =="LA ESMERALDA" & cod_upz == ""
replace cod_upz = "UPZ52" if nombre_upz =="LA FLORA" & cod_upz == ""
replace cod_upz = "UPZ25" if nombre_upz =="LA FLORESTA" & cod_upz == ""
replace cod_upz = "UPZ50" if nombre_upz =="LA GLORIA" & cod_upz == ""
replace cod_upz = "UPZ92" if nombre_upz =="LA MACARENA" & cod_upz == ""
replace cod_upz = "UPZ102" if nombre_upz =="LA SABANA" & cod_upz == ""
replace cod_upz = "UPZ10" if nombre_upz =="LA URIBE" & cod_upz == ""
replace cod_upz = "UPZ95" if nombre_upz =="LAS CRUCES" & cod_upz == ""
replace cod_upz = "UPZ26" if nombre_upz =="LAS FERIAS" & cod_upz == ""
replace cod_upz = "UPZ83" if nombre_upz =="LAS MARGARITAS" & cod_upz == ""
replace cod_upz = "UPZ93" if nombre_upz =="LAS NIEVES" & cod_upz == ""
replace cod_upz = "UPZ98" if nombre_upz =="LOS ALCAZARES" & cod_upz == ""
replace cod_upz = "UPZ21" if nombre_upz =="LOS ANDES" & cod_upz == ""
replace cod_upz = "UPZ13" if nombre_upz =="LOS CEDROS" & cod_upz == ""
replace cod_upz = "UPZ51" if nombre_upz =="LOS LIBERTADORES" & cod_upz == ""
replace cod_upz = "UPZ96" if nombre_upz =="LOURDES" & cod_upz == ""
replace cod_upz = "UPZ67" if nombre_upz =="LUCERO" & cod_upz == ""
replace cod_upz = "UPZ53" if nombre_upz =="MARCO FIDEL SUAREZ" & cod_upz == ""
replace cod_upz = "UPZ54" if nombre_upz =="MARRUECOS" & cod_upz == ""
replace cod_upz = "UPZ29" if nombre_upz =="MINUTO DE DIOS" & cod_upz == ""
replace cod_upz = "UPZ114" if nombre_upz =="MODELIA" & cod_upz == ""
replace cod_upz = "UPZ64" if nombre_upz =="MONTEBLANCO" & cod_upz == ""
replace cod_upz = "UPZ64" if nombre_upz =="MONTE BLANCO" & cod_upz == ""
replace cod_upz = "UPZ41" if nombre_upz =="MUZU" & cod_upz == ""
replace cod_upz = "UPZ24" if nombre_upz =="NIZA" & cod_upz == ""
replace cod_upz = "UPZ90" if nombre_upz =="PARDO RUBIO" & cod_upz == ""
replace cod_upz = "UPZ60" if nombre_upz =="PARQUE ENTRENUBES" & cod_upz == ""
replace cod_upz = "UPZ103" if nombre_upz =="PARQUE SALITRE" & cod_upz == ""
replace cod_upz = "UPZ104" if nombre_upz =="PARQUE SIMON BOLIVAR" & cod_upz == ""
replace cod_upz = "UPZ104" if nombre_upz =="PARQUE SIMON BOLIVAR - CAN" & cod_upz == ""
replace cod_upz = "UPZ1" if nombre_upz =="PASEO DE LOS LIBERTADORES" 
replace cod_upz = "UPZ82" if nombre_upz =="PATIO BONITO" & cod_upz == ""
replace cod_upz = "UPZ111" if nombre_upz =="PUENTE ARANDA" & cod_upz == ""
replace cod_upz = "UPZ107" if nombre_upz =="QUINTA PAREDES" & cod_upz == ""
replace cod_upz = "UPZ39" if nombre_upz =="QUIROGA" & cod_upz == ""
replace cod_upz = "UPZ38" if nombre_upz =="RESTREPO" & cod_upz == ""
replace cod_upz = "UPZ91" if nombre_upz =="SAGRADO CORAZON" & cod_upz == ""
replace cod_upz = "UPZ32" if nombre_upz =="SAN BLAS" & cod_upz == ""
replace cod_upz = "UPZ11" if nombre_upz =="SAN CRISTOBAL NORTE" & cod_upz == ""
replace cod_upz = "UPZ66" if nombre_upz =="SAN FRANCISCO" & cod_upz == ""
replace cod_upz = "UPZ89" if nombre_upz =="SAN ISIDRO - PATIOS" & cod_upz == ""
replace cod_upz = "UPZ89" if nombre_upz =="SAN ISIDRO-PATIOS" & cod_upz == ""
replace cod_upz = "UPZ36" if nombre_upz =="SAN JOSE" & cod_upz == ""
replace cod_upz = "UPZ17" if nombre_upz =="SAN JOSE DE BAVARIA" & cod_upz == ""
replace cod_upz = "UPZ43" if nombre_upz =="SAN RAFAEL"  & cod_upz == ""
replace cod_upz = "UPZ16" if nombre_upz =="SANTA BARBARA" & cod_upz == ""
replace cod_upz = "UPZ31" if nombre_upz =="SANTA CECILIA" & cod_upz == ""
replace cod_upz = "UPZ37" if nombre_upz =="SANTA ISABEL" & cod_upz == ""
replace cod_upz = "UPZ33" if nombre_upz =="SOCIEGO" & cod_upz == ""
replace cod_upz = "UPZ33" if nombre_upz =="SOSIEGO" & cod_upz == ""
replace cod_upz = "UPZ27" if nombre_upz =="SUBA" & cod_upz == ""
replace cod_upz = "UPZ101" if nombre_upz =="TEUSAQUILLO" & cod_upz == ""
replace cod_upz = "UPZ71" if nombre_upz =="TIBABUYES" & cod_upz == ""
replace cod_upz = "UPZ48" if nombre_upz =="TIMIZA" & cod_upz == ""
replace cod_upz = "UPZ78" if nombre_upz =="TINTAL NORTE" & cod_upz == ""
replace cod_upz = "UPZ87" if nombre_upz =="TINTAL SUR" & cod_upz == ""
replace cod_upz = "UPZ12" if nombre_upz =="TOBERIN" & cod_upz == ""
replace cod_upz = "UPZ62" if nombre_upz =="TUNJUELITO" & cod_upz == ""
replace cod_upz = "UPZ14" if nombre_upz =="USAQUEN" & cod_upz == ""
replace cod_upz = "UPZ42" if nombre_upz =="VENECIA" & cod_upz == ""
replace cod_upz = "UPZ9" if nombre_upz =="VERBENAL" & cod_upz == ""
replace cod_upz = "UPZ77" if nombre_upz =="ZONA FRANCA" & cod_upz == ""
replace cod_upz = "UPZ108" if nombre_upz =="ZONA INDUSTRIAL" & cod_upz == ""

tab nombre_upz if cod_upz == "", m
drop if cod_upz == ""

collapse (sum) one VALOR_PROGRAMADO, by( cod_upz Fecha year month day grupo_sisben clasificacion_sisben ciclo SEXOBENEFICIARIO COBRADO )

order cod_upz Fecha year month day grupo_sisben clasificacion_sisben  ciclo SEXOBENEFICIARIO COBRADO one VALOR_PROGRAMADO

save "SDIS\SDIS cllp.dta", replace

gen GR = "_1" if grupo_sisben == "1. SISBEN IV - A" | grupo_sisben ==  "1. SISBEN IV A" | grupo_sisben ==  "2. SISBEN IV - B" | grupo_sisben ==  "2. SISBEN IV B"
replace GR = "_2" if grupo_sisben == "3. SISBEN IV C"| grupo_sisben ==  "4. SISBEN IV D"
replace GR = "_3" if grupo_sisben == "5. SISBEN III <=30.56"
replace GR = "_4" if grupo_sisben == "6. SISBEN III >30.56 y <=54.86"
replace GR = "_5" if grupo_sisben == "7. NO PRIORIZADOS" | grupo_sisben == ""

gen SEXO = ""
replace SEXO = "_H" if SEXOBENEFICIARIO == "HOMBRE"
replace SEXO = "_M" if SEXOBENEFICIARIO == "MUJER"
replace SEXO = "_N" if SEXOBENEFICIARIO == "NA"

drop grupo_sisben SEXOBENEFICIARIO

rename VALOR_PROGRAMADO Monto

collapse (sum) one Monto, by(cod_upz Fecha year month day SEXO GR)

reshape wide one Monto, i(cod_upz Fecha year month day SEXO) j(GR) string
reshape wide one_1 Monto_1 one_2 Monto_2 one_3 Monto_3 one_4 Monto_4 one_5 Monto_5, i(cod_upz Fecha year month day) j(SEXO) string

recode one_1_H Monto_1_H one_2_H Monto_2_H one_3_H Monto_3_H one_4_H Monto_4_H one_5_H Monto_5_H one_1_M Monto_1_M one_2_M Monto_2_M one_3_M Monto_3_M one_4_M Monto_4_M one_5_M Monto_5_M (mis = 0)

gen Monto_H = Monto_1_H + Monto_2_H + Monto_3_H + Monto_4_H + Monto_5_H 
gen Monto_M = Monto_1_M + Monto_2_M + Monto_3_M + Monto_4_M + Monto_5_M 
gen Monto_1 = Monto_1_H + Monto_1_M
gen Monto_2 = Monto_2_H + Monto_2_M
gen Monto_3 = Monto_3_H + Monto_3_M
gen Monto_4 = Monto_4_H + Monto_4_M
gen Monto_5 = Monto_5_H + Monto_5_M
gen Monto = Monto_H + Monto_M

gen one_H = one_1_H + one_2_H + one_3_H + one_4_H + one_5_H 
gen one_M = one_1_M + one_2_M + one_3_M + one_4_M + one_5_M 
gen one_1 = one_1_H + one_1_M
gen one_2 = one_2_H + one_2_M
gen one_3 = one_3_H + one_3_M
gen one_4 = one_4_H + one_4_M
gen one_5 = one_5_H + one_5_M 
gen one = one_H + one_M

local vars "one_1_H Monto_1_H one_2_H Monto_2_H one_3_H Monto_3_H one_4_H Monto_4_H one_5_H Monto_5_H one_1_M Monto_1_M one_2_M Monto_2_M one_3_M Monto_3_M one_4_M Monto_4_M one_5_M Monto_5_M Monto_H Monto_M Monto_1 Monto_2 Monto_3 Monto_4 Monto_5 Monto one_H one_M one_1 one_2 one_3 one_4 one_5 one"

* Iterar sobre cada variable y agregar el prefijo
foreach var of local vars {
    rename `var' IMG_`var'
}

rename cod_upz COD_UPZ

save "SDIS\SDIS_cllp_final.dta", replace

