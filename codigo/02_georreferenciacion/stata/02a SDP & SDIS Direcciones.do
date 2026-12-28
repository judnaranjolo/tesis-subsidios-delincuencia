* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198

cd "RUTA_LOCAL/Tesis/Data"

use "SDIS\Update 2024\20240107h1400_BM_SDIS_Ciclo012024.dta", clear 

keep RSH_dir_vivienda RSH_Coord_x_manual_rec RSH_Coord_y_manual_rec

duplicates drop RSH_dir_vivienda, force

rename (RSH_dir_vivienda RSH_Coord_x_manual_rec RSH_Coord_y_manual_rec) (DIRECCION Latitud Longitud)

sort DIRECCION
replace DIRECCION = trim(DIRECCION)
replace DIRECCION = regexr(DIRECCION, " +", " ")

drop if DIRECCION ==  ""
drop if DIRECCION ==  "ESTE"
drop if DIRECCION ==  "NORTE"
drop if DIRECCION ==  "#"
drop if DIRECCION ==  "- -"
drop if DIRECCION ==  "-"
drop if DIRECCION ==  "."
drop if DIRECCION ==  "0"
drop if DIRECCION ==  "*"
drop if DIRECCION ==  "--"

gen DIRECCION2 = ustrtrim(DIRECCION)
drop DIRECCION
rename DIRECCION2 DIRECCION
desc DIRECCION

duplicates drop DIRECCION, force

save "SDIS\Intermedios\SDIS_Dir_Geo00.dta", replace

replace DIRECCION = upper(ustrto(ustrnormalize(DIRECCION, "nfd"), "ascii", 2))

replace DIRECCION = regexr(DIRECCION, "CARRERA", "KR ")
replace DIRECCION = regexr(DIRECCION, "CARERRA ", "KR ")
replace DIRECCION = regexr(DIRECCION, "CARERA ", "KR ")
replace DIRECCION = regexr(DIRECCION, "TRANSVERSAL ", "TV ")
replace DIRECCION = regexr(DIRECCION, "TRASNVERSAL ", "TV ")
replace DIRECCION = regexr(DIRECCION, "TRASVERSAL ", "TV ")
replace DIRECCION = regexr(DIRECCION, "TRASV ", "TV ")
replace DIRECCION = regexr(DIRECCION, "TRANS ", "TV ")
replace DIRECCION = regexr(DIRECCION, "TRAN ", "TV ")
replace DIRECCION = regexr(DIRECCION, "TRAV ", "TV ")
replace DIRECCION = regexr(DIRECCION, "TRA ", "TV ")
replace DIRECCION = regexr(DIRECCION, "TRV ", "TV ")
replace DIRECCION = regexr(DIRECCION, "TR ", "TV ")
replace DIRECCION = regexr(DIRECCION, "CAR ", "KR ")
replace DIRECCION = regexr(DIRECCION, "CRA", "KR ")
replace DIRECCION = regexr(DIRECCION, "KRA", "KR ")
replace DIRECCION = regexr(DIRECCION, "CR", "KR ")
replace DIRECCION = regexr(DIRECCION, "CALLE", "CL ")
replace DIRECCION = regexr(DIRECCION, "CALLA", "CL ")
replace DIRECCION = regexr(DIRECCION, "CALL", "CL ")
replace DIRECCION = regexr(DIRECCION, "CLL", "CL ")
replace DIRECCION = regexr(DIRECCION, "AVENIDA", "AV ")
replace DIRECCION = regexr(DIRECCION, "DIAGONAL", "DG ")
replace DIRECCION = regexr(DIRECCION, "DIAG", "DG ")

replace DIRECCION = regexr(DIRECCION, "NUMERO", "")
replace DIRECCION = regexr(DIRECCION, "NO", "")
replace DIRECCION = regexr(DIRECCION, "#", "")

replace DIRECCION = regexr(DIRECCION, "^-", "")
replace DIRECCION = regexr(DIRECCION, "^ ", "")
replace DIRECCION = regexr(DIRECCION, "^\.", "")
replace DIRECCION = regexr(DIRECCION, "^-", "")
replace DIRECCION = regexr(DIRECCION, "^ ", "")
replace DIRECCION = regexr(DIRECCION, "^\.", "")


replace DIRECCION = regexr(DIRECCION, " CONJUNTO.*", "")
replace DIRECCION = regexr(DIRECCION, " CONJ.*", "")
replace DIRECCION = regexr(DIRECCION, " PISO.*", "")
replace DIRECCION = regexr(DIRECCION, " PI.*", "")
replace DIRECCION = regexr(DIRECCION, " PS.*", "")
replace DIRECCION = regexr(DIRECCION, " AP.*", "")
replace DIRECCION = regexr(DIRECCION, " CU.*", "")
replace DIRECCION = regexr(DIRECCION, " INT.*", "")
replace DIRECCION = regexr(DIRECCION, " IN.*", "")
replace DIRECCION = regexr(DIRECCION, " PU.*", "")
replace DIRECCION = regexr(DIRECCION, " CASA.*", "")
replace DIRECCION = regexr(DIRECCION, " CA.*", "")
replace DIRECCION = regexr(DIRECCION, " CS.*", "")
replace DIRECCION = regexr(DIRECCION, " LOTE.*", "")
replace DIRECCION = regexr(DIRECCION, " LT.*", "")
replace DIRECCION = regexr(DIRECCION, " PS.*", "")
replace DIRECCION = regexr(DIRECCION, " TORRE.*", "")
replace DIRECCION = regexr(DIRECCION, " TO.*", "")
replace DIRECCION = regexr(DIRECCION, " MANZA.*", "")
replace DIRECCION = regexr(DIRECCION, " MZ.*", "")
replace DIRECCION = regexr(DIRECCION, " BLOQUE.*", "")
replace DIRECCION = regexr(DIRECCION, " BL.*", "")
replace DIRECCION = regexr(DIRECCION, " BQ.*", "")

forvalues i = 1(1)6{
	replace DIRECCION = regexr(DIRECCION, "    ", " ")
	replace DIRECCION = regexr(DIRECCION, "   ", " ")
	replace DIRECCION = regexr(DIRECCION, "  ", " ")
	replace DIRECCION = regexr(DIRECCION, "  ", " ")
}

replace DIRECCION = trim(DIRECCION)


duplicates drop DIRECCION, force

save "SDIS\Intermedios\SDIS_Dir_Geo.dta", replace
