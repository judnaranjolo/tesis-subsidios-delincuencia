* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198



cd "RUTA_LOCAL/Tesis/Data/IDECA/GDR_df/" 



import delimited "ESoc.txt", clear stringcols(_all)
save "ESoc.dta", replace
keep in 1/100
export excel using "GDR_df.xlsx", sheet("Esoc") sheetmodify firstrow(variables)
import delimited "Uso.txt", clear stringcols(_all)
save "Uso.dta", replace
keep in 1/100
export excel using "GDR_df.xlsx", sheet("Uso") sheetmodify firstrow(variables)
import delimited "Estado.txt", clear stringcols(_all)
save "Estado.dta", replace
keep in 1/100
export excel using "GDR_df.xlsx", sheet("Estado") sheetmodify firstrow(variables)
import delimited "Pedio.txt", clear stringcols(_all)
save "Pedio.dta", replace
keep in 1/100
export excel using "GDR_df.xlsx", sheet("Pedio") sheetmodify firstrow(variables)
