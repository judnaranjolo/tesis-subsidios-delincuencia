* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198

cd "RUTA_LOCAL/Tesis/Data"


use "SDIS\20231013_Dp_consulta.dta", clear

rename id_hogar_beneficiario rsh_id_hogar

merge m:1 rsh_id_hogar using "SDIS\Update 2024\id_hogar&Geo.dta", gen(mrg_Hog_geo)
drop if mrg_Hog_geo == 2

gen RSH_dir_vivienda = ustrtrim(direccion)
merge m:1 RSH_dir_vivienda using "SDIS\Update 2024\dir&Geo.dta", gen(mrg_dir_geo) update 
drop if mrg_dir_geo == 2
 
order rsh_id_hogar RSH_dir_vivienda nombre_localidad nombre_upz latitud longitud
 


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


gen GR = "_1" if grupo_sisben == "1. SISBEN IV - A" | grupo_sisben ==  "1. SISBEN IV A" | grupo_sisben ==  "2. SISBEN IV - B" | grupo_sisben ==  "2. SISBEN IV B"
replace GR = "_2" if grupo_sisben == "3. SISBEN IV C"| grupo_sisben ==  "4. SISBEN IV D"
replace GR = "_3" if grupo_sisben == "5. SISBEN III <=30.56"
replace GR = "_4" if grupo_sisben == "6. SISBEN III >30.56 y <=54.86"
replace GR = "_5" if grupo_sisben == "7. NO PRIORIZADOS" | grupo_sisben == ""

gen SEXO = ""
replace SEXO = "_H" if SEXOBENEFICIARIO == "HOMBRE"
replace SEXO = "_M" if SEXOBENEFICIARIO == "MUJER"
replace SEXO = "_N" if SEXOBENEFICIARIO == "NA"

drop rsh_id_hogar RSH_dir_vivienda nombre_localidad nombre_upz direccion SEXOBENEFICIARIO grupo_sisben clasificacion_sisben FECHA_COBRO ciclo anio entidad_financiera fecha_transaccion id_hogar_beneficiarioa mrg_Hog_geo mrg_dir_geo day COBRADO

save "SDIS\SDIS_HOG_DIR_GEO_tx.dta", replace




**** Bases SDP


import excel "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DPSdir_SDIS_UPZ.xlsx", sheet("Sheet1") firstrow clear

duplicates report DIRECCION_or 
duplicates drop DIRECCION_or, force

keep DIRECCION_or geometry NOMBRE_UPZ COD_UPZ

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DPSdir_SDIS_UPZ_neu1013.dta", replace


merge m:1 DIRECCION_or using "RUTA_LOCAL/Tesis/Data/Direcciones/final_DPS&SDIS.dta", gen(mrg_3) update

merge m:1 DIRECCION_or using "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/Dir_NoMrg_UPZ.dta", gen(mrg_2) update

merge m:1 DIRECCION_or using "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/Dir_Geo_IDECA_UPZ.dta", gen(mrg_1) update

merge m:1 DIRECCION_or using "RUTA_LOCAL/Tesis/Data/Direcciones/final_sdis_dir_light.dta", gen(mrg_0) update
