* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198

cd "RUTA_LOCAL/Tesis/Data"

import excel "Controles\UPZ_L.xlsx", sheet("Sheet1") firstrow clear 
drop A
save "Controles\UPZ_L.dta", replace

import excel "Controles\UPZ_pers_ipm.xlsx", sheet("Sheet1") firstrow clear
drop IPM_p TP27_PERSO CMNOMUPLA
gen IMP_p = hogares_ipm / TP16_HOG
drop TP16_HOG
rename CMIUUPLA COD_UPZ
save "Controles\UPZ_ipm.dta", replace

import excel "Controles\UPZ_dist.xlsx", sheet("Sheet1") firstrow clear 
drop CMNOMUPLA 
rename CMIUUPLA COD_UPZ
save "Controles\UPZ_dist.dta", replace

import excel "Controles\Disimilitud_ipm.xlsx", sheet("Sheet1") firstrow clear
rename CMIUUPLA COD_UPZ
save "Controles\Disimilitud_ipm.dta", replace


import excel "Movilidad\Export\Movilidad_TM_UPZ.xlsx", sheet("Sheet1") firstrow clear 

* Paso 1: Generar una variable de fecha semanal basada en el año y la semana
gen YW = yw(año, semana)

* Paso 2: Dar formato a la variable como fecha semanal
format YW %tw

drop año semana
order COD_UPZ YW weighted_validations
drop if YW == . 

save "Movilidad\Export\Movilidad_TM_UPZ.dta", replace


***
import delimited "GEE\NightLights_UPZ_2020_2022_monthly.csv", clear 

* Paso 1: Convertir 'month_start' a formato fecha mensual
gen YM = mofd(date(month_start, "YMD"))
format YM %tm

drop systemindex nombre_upz shape_area shape_leng dataset relacion geo month_end month_start

rename (cod_upz mean) (COD_UPZ Nlights)

order COD_UPZ YM Nlights 
collapse (mean) Nlights, by(COD_UPZ YM)

save "GEE\NightLights_UPZ_2020_2022_monthly.dta", replace 

* Importar los archivos CSV y convertirlos a formato .dta

* Importar el archivo 2022 y guardarlo como .dta
import delimited "GEE\Precipitation_UPZ_2022_weekly.csv", clear
save "GEE\Precipitation_UPZ_2022_weekly.dta", replace

* Importar el archivo 2020 y guardarlo como .dta
import delimited "GEE\Precipitation_UPZ_2020_weekly.csv", clear
save "GEE\Precipitation_UPZ_2020_weekly.dta", replace

* Importar el archivo 2021 y guardarlo como .dta
import delimited "GEE\Precipitation_UPZ_2021_weekly.csv", clear
save "GEE\Precipitation_UPZ_2021_weekly.dta", replace

* Hacer el append de las tres bases de datos

* Abrir la base de datos del 2022
use "GEE\Precipitation_UPZ_2022_weekly.dta", clear
append using "GEE\Precipitation_UPZ_2020_weekly.dta"
append using "GEE\Precipitation_UPZ_2021_weekly.dta"

* Guardar la base de datos combinada
save "GEE\Precipitation_UPZ_combined.dta", replace


use "GEE\Precipitation_UPZ_combined.dta", clear
drop systemindex nombre_upz shape_area shape_leng dataset relacion geo  

* Paso 1: Convertir la variable 'week_start' en una fecha Stata
gen start_date = date(week_start, "YMD")
gen YW = yw(year(start_date), week(start_date))
format YW %tw

drop start_date week_start

rename (cod_upz mean) (COD_UPZ Precipi)

order COD_UPZ YW Precipi 
collapse (mean) Precipi, by(COD_UPZ YW)

save "GEE\Precipitation_UPZ_20to22.dta", replace



import excel "RUTA_LOCAL/Tesis/Data/BanRep/def.xlsx", sheet("Sheet1") firstrow clear

destring Year Month, replace
gen YM = ym(Year, Month)  // Crea la variable de año-mes
format YM %tm             // Aplica el formato de tiempo mensual

drop Year Month

save "RUTA_LOCAL/Tesis/Data/BanRep/def.dta", replace
