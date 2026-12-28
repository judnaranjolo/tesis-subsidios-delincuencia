* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198



use "RUTA_LOCAL/Tesis/Data/DPS/DPS direcciones/DPS_dir", clear 

drop LOCALIDAD BARRIO one 

gen id = _n
rename DIRECCION direccion
gen direccion_or = direccion

order id direccion direccion_or

sort direccion
replace direccion = trim(direccion)
replace direccion = regexr(direccion, " +", " ")
replace direccion = ustrtrim(direccion)

replace direccion = upper(ustrto(ustrnormalize(direccion, "nfd"), "ascii", 2))

replace direccion = regexr(direccion, "CARRERA", "KR ")
replace direccion = regexr(direccion, "CARERRA ", "KR ")
replace direccion = regexr(direccion, "CARERA ", "KR ")
replace direccion = regexr(direccion, "TRANSVERSAL ", "TV ")
replace direccion = regexr(direccion, "TRASNVERSAL ", "TV ")
replace direccion = regexr(direccion, "TRASVERSAL ", "TV ")
replace direccion = regexr(direccion, "TRASV ", "TV ")
replace direccion = regexr(direccion, "TRANS ", "TV ")
replace direccion = regexr(direccion, "TRAN ", "TV ")
replace direccion = regexr(direccion, "TRAV ", "TV ")
replace direccion = regexr(direccion, "TRA ", "TV ")
replace direccion = regexr(direccion, "TRV ", "TV ")
replace direccion = regexr(direccion, "TR ", "TV ")
replace direccion = regexr(direccion, "CAR ", "KR ")
replace direccion = regexr(direccion, "CRA", "KR ")
replace direccion = regexr(direccion, "KRA", "KR ")
replace direccion = regexr(direccion, "CR", "KR ")
replace direccion = regexr(direccion, "CALLE", "CL ")
replace direccion = regexr(direccion, "CALLA", "CL ")
replace direccion = regexr(direccion, "CALL", "CL ")
replace direccion = regexr(direccion, "CLL", "CL ")
replace direccion = regexr(direccion, "AVENIDA", "AV ")
replace direccion = regexr(direccion, "DIAGONAL", "DG ")
replace direccion = regexr(direccion, "DIAG", "DG ")

replace direccion = regexr(direccion, "NUMERO", "")
replace direccion = regexr(direccion, "NO", "")
replace direccion = regexr(direccion, "#", "")

replace direccion = regexr(direccion, "^-", "")
replace direccion = regexr(direccion, "^ ", "")
replace direccion = regexr(direccion, "^\.", "")
replace direccion = regexr(direccion, "^-", "")
replace direccion = regexr(direccion, "^ ", "")
replace direccion = regexr(direccion, "^\.", "")

replace direccion = regexr(direccion, " +", " ")

duplicates drop direccion_or, force

save "RUTA_LOCAL/Tesis/Data/DPS/DPS direcciones/DPS_dir_c1", replace 



use "RUTA_LOCAL/Tesis/Data/SDIS/SDIS_dir_noGeo.dta", clear 


drop nombre_localidad 

gen id = _n
gen direccion_or = direccion

order id direccion direccion_or

sort direccion
replace direccion = trim(direccion)
replace direccion = regexr(direccion, " +", " ")
replace direccion = ustrtrim(direccion)

replace direccion = upper(ustrto(ustrnormalize(direccion, "nfd"), "ascii", 2))

replace direccion = regexr(direccion, "CARRERA", "KR ")
replace direccion = regexr(direccion, "CARERRA ", "KR ")
replace direccion = regexr(direccion, "CARERA ", "KR ")
replace direccion = regexr(direccion, "TRANSVERSAL ", "TV ")
replace direccion = regexr(direccion, "TRASNVERSAL ", "TV ")
replace direccion = regexr(direccion, "TRASVERSAL ", "TV ")
replace direccion = regexr(direccion, "TRASV ", "TV ")
replace direccion = regexr(direccion, "TRANS ", "TV ")
replace direccion = regexr(direccion, "TRAN ", "TV ")
replace direccion = regexr(direccion, "TRAV ", "TV ")
replace direccion = regexr(direccion, "TRA ", "TV ")
replace direccion = regexr(direccion, "TRV ", "TV ")
replace direccion = regexr(direccion, "TR ", "TV ")
replace direccion = regexr(direccion, "CAR ", "KR ")
replace direccion = regexr(direccion, "CRA", "KR ")
replace direccion = regexr(direccion, "KRA", "KR ")
replace direccion = regexr(direccion, "CR", "KR ")
replace direccion = regexr(direccion, "CALLE", "CL ")
replace direccion = regexr(direccion, "CALLA", "CL ")
replace direccion = regexr(direccion, "CALL", "CL ")
replace direccion = regexr(direccion, "CLL", "CL ")
replace direccion = regexr(direccion, "AVENIDA", "AV ")
replace direccion = regexr(direccion, "DIAGONAL", "DG ")
replace direccion = regexr(direccion, "DIAG", "DG ")

replace direccion = regexr(direccion, "NUMERO", "")
replace direccion = regexr(direccion, "NO", "")
replace direccion = regexr(direccion, "#", "")

replace direccion = regexr(direccion, "^-", "")
replace direccion = regexr(direccion, "^ ", "")
replace direccion = regexr(direccion, "^\.", "")
replace direccion = regexr(direccion, "^-", "")
replace direccion = regexr(direccion, "^ ", "")
replace direccion = regexr(direccion, "^\.", "")

replace direccion = regexr(direccion, " +", " ")

duplicates drop direccion_or, force


save "RUTA_LOCAL/Tesis/Data/SDIS/SDIS_dir_noGeo_c1.dta", replace 

