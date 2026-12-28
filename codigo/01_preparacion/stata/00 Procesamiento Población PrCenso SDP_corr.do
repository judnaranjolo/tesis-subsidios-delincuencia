* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198

cd "RUTA_LOCAL/Tesis/"

clear all 


import excel "Data\SDP\202503_upz_proyeccion_hogares_viviendas_2018_2035.xlsx", sheet("Proy Hogares UPZ") cellrange(A8:X123) firstrow clear

drop if CódigoUPZ == .
keep CódigoUPZ UPZ Y2019 Y2020 Y2021 Y2022

reshape long Y, i(CódigoUPZ UPZ) j(year)
rename Y TP16_HOG

rename UPZ NOMBRE_UPZ
drop CódigoUPZ 

save "Data\Procesados\SDP&UPZ_Hog.dta", replace



import excel "Data\SDP\202503_upz_proyeccion_retroproyeccion_poblacion_2005_2035.xlsx", sheet("Hoja1") cellrange(A5:BO3477) firstrow clear

keep if AÑO == 2019 | AÑO == 2020 | AÑO == 2021 | AÑO == 2022

keep CódigoLocalidad NombreLocalidad CódigoUPZ NombreUPZ AÑO Total
rename NombreUPZ NOMBRE_UPZ
rename Total TP27_PERSO
rename AÑO year
rename CódigoLocalidad TP_LC_CM
rename NombreLocalidad NMB_LC_CM

merge 1:1 NOMBRE_UPZ year using "Data\Procesados\SDP&UPZ_Hog.dta", gen(mrg_hog)

drop mrg_hog 

save "Data\Procesados\SDP&UPZ_POP.dta", replace
