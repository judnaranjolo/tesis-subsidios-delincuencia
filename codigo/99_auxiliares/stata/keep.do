* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198



use "RUTA_LOCAL/Tesis/Data/SDIS/Update 2024/20240107h1400_BM_SDIS_Ciclo012024.dta" 
keep RSH_id_hogar RSH_num_documento RSH_grupo_S4 RSH_clasificacion_S4  RSH_Coord_x_manual_rec RSH_Coord_y_manual_rec
gen one = 1 
gen Pobre = 0
replace Pobre = 1 if RSH_grupo_S4 == "1. SISBEN IV - A" |  RSH_grupo_S4 == "2. SISBEN IV - B"
replace Pobre = 0 if RSH_grupo_S4 == "3. SISBEN IV - C" |  RSH_grupo_S4 == "4. SISBEN IV - D"
collapse (sum) one Pobre (first) RSH_Coord_x_manual_rec RSH_Coord_y_manual_rec, by(RSH_id_hogar RSH_grupo_S4 RSH_clasificacion_S4 )
save "RUTA_LOCAL/Tesis/Data/SDIS/Update 2024/20240107h1400_BM_SDIS_Ciclo012024_light.dta", replace
