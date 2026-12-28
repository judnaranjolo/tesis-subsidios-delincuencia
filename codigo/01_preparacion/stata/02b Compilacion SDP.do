* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198


**# Bookmark #1

use "BM_IMG.dta", clear 

*duplicates report id
*duplicates report id prnacion22

collapse (first) prnacion22 grupos , by (cod_upz id)

split prnacion22, parse(" ")

rename (prnacion221 prnacion222 prnacion223 prnacion224 prnacion225) (famAcc jovAcc CM IngSol IVA) 

foreach i in famAcc jovAcc CM IngSol IVA{
	rename `i' SDP_22_`i'
	replace  SDP_22_`i' = "1" if SDP_22_`i' != "0"
	destring SDP_22_`i', replace 
}

gen GR = 1 if grupos == "1. SISBEN IV A" | grupos ==  "2. SISBEN IV B"
replace GR = 2 if grupos == "3. SISBEN IV C"
replace GR = 3 if grupos == "5. SISBEN III <=30.56"
replace GR = 4 if grupos == "6. SISBEN III >30.56 y <=54.86"
replace GR = 5 if grupos ==  "4. SISBEN IV D"
replace GR = 6 if GR == .

save "RUTA_LOCAL/Tesis/Data/SDP/SDP_hog22.dta", replace

