* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198


clear all 

cd "RUTA_LOCAL/Tesis/Data/SDP"

import delimited "BM_IMG_22_1-2022-105939.txt", clear

save "BM_IMG.dta", replace 


*** Previa s
use "RUTA_LOCAL/Tesis/Data/Procesados/UPZ_POP_shp.dta", clear
drop index_right index
order TP_LC_CM NMB_LC_CM COD_UPZ NOMBRE_UPZ TP16_HOG TP27_PERSO
rename COD_UPZ UPZ_str
save "RUTA_LOCAL/Tesis/Data/Procesados/UPZ_POP_shp.dta", replace
*** Previa f



**# Bookmark #1

use "BM_IMG.dta", clear 

*duplicates report id
*duplicates report id prnacion22

duplicates drop id, force

split prnacion22, parse(" ")

rename (prnacion221 prnacion222 prnacion223 prnacion224 prnacion225) (famAcc jovAcc CM IngSol IVA) 

foreach i in famAcc jovAcc CM IngSol IVA{
	replace  `i' = "1" if `i' != "0"
	destring `i', replace 
}

gen one = 1 

gen GR = 1 if grupos == "1. SISBEN IV A" | grupos ==  "2. SISBEN IV B"
replace GR = 2 if grupos == "3. SISBEN IV C"| grupos ==  "4. SISBEN IV D"
replace GR = 3 if grupos == "5. SISBEN III <=30.56"
replace GR = 4 if grupos == "6. SISBEN III >30.56 y <=54.86"
replace GR = 5 if GR == .

collapse (sum) one , by(GR)



collapse (sum) one famAcc jovAcc CM IngSol IVA, by(cod_upz GR)

drop if cod_upz == . 

tostring cod_upz, gen(UPZ_str)
drop cod_upz
replace UPZ_str = "UPZ" + UPZ_str

/*merge m:1 UPZ_str using "RUTA_LOCAL/Tesis/Data/Procesados/UPZ_POP_shp.dta", gen(mrg_1)
drop if mrg_1 == 2 
drop mrg_1 TP16_HOG TP27_PERSO*/

reshape wide one famAcc jovAcc CM IngSol IVA, i(UPZ_str) j(GR)

recode one1 famAcc1 jovAcc1 CM1 IngSol1 IVA1 one2 famAcc2 jovAcc2 CM2 IngSol2 IVA2 one3 famAcc3 jovAcc3 CM3 IngSol3 IVA3 one4 famAcc4 jovAcc4 CM4 IngSol4 IVA4 one5 famAcc5 jovAcc5 CM5 IngSol5 IVA5 (mis = 0)

gen CM = CM1	 + CM2	 + CM3	 + CM4	 + CM5
gen FA = famAcc1	 + famAcc2	 + famAcc3	 + famAcc4	 + famAcc5
gen IS = IngSol1	 + IngSol2	 + IngSol3	 + IngSol4	 + IngSol5
gen IVA = IVA1	 + IVA2	 + IVA3	 + IVA4	 + IVA5
gen JA = jovAcc1	 + jovAcc2	 + jovAcc3	 + jovAcc4	 + jovAcc5
gen IMG = one1	 + one2	 + one3	 + one4	 + one5

local vars "one1 famAcc1 jovAcc1 CM1 IngSol1 IVA1 one2 famAcc2 jovAcc2 CM2 IngSol2 IVA2 one3 famAcc3 jovAcc3 CM3 IngSol3 IVA3 one4 famAcc4 jovAcc4 CM4 IngSol4 IVA4 one5 famAcc5 jovAcc5 CM5 IngSol5 IVA5 CM FA IS IVA JA IMG"

* Iterar sobre cada variable y agregar el prefijo
foreach var of local vars {
    rename `var' SDP_`var'
}

save "SGP_cllpBM.dta", replace
export excel using "SGP_cllpBM.xlsx", firstrow(variables) replace





* est descri
**# Bookmark #1
**# Bookmark #1

use "BM_IMG.dta", clear 

*duplicates report id
*duplicates report id prnacion22

duplicates drop id, force

split prnacion22, parse(" ")

rename (prnacion221 prnacion222 prnacion223 prnacion224 prnacion225) (famAcc jovAcc CM IngSol IVA) 

foreach i in famAcc jovAcc CM IngSol IVA{
	replace  `i' = "1" if `i' != "0"
	destring `i', replace 
}

gen one = 1 

gen GR = 1 if grupos == "1. SISBEN IV A" | grupos ==  "2. SISBEN IV B"
replace GR = 2 if grupos == "3. SISBEN IV C"| grupos ==  "4. SISBEN IV D"
replace GR = 3 if grupos == "5. SISBEN III <=30.56"
replace GR = 4 if grupos == "6. SISBEN III >30.56 y <=54.86"
replace GR = 5 if GR == .

collapse (sum) one famAcc jovAcc CM IngSol IVA, by(cod_upz GR)

tostring cod_upz, gen(UPZ_str)
drop cod_upz
replace UPZ_str = "UPZ" + UPZ_str

/*merge m:1 UPZ_str using "RUTA_LOCAL/Tesis/Data/Procesados/UPZ_POP_shp.dta", gen(mrg_1)
drop if mrg_1 == 2 
drop mrg_1 TP16_HOG TP27_PERSO*/

reshape wide one famAcc jovAcc CM IngSol IVA, i(UPZ_str) j(GR)

recode one1 famAcc1 jovAcc1 CM1 IngSol1 IVA1 one2 famAcc2 jovAcc2 CM2 IngSol2 IVA2 one3 famAcc3 jovAcc3 CM3 IngSol3 IVA3 one4 famAcc4 jovAcc4 CM4 IngSol4 IVA4 one5 famAcc5 jovAcc5 CM5 IngSol5 IVA5 (mis = 0)

gen CM = CM1	 + CM2	 + CM3	 + CM4	 + CM5
gen FA = famAcc1	 + famAcc2	 + famAcc3	 + famAcc4	 + famAcc5
gen IS = IngSol1	 + IngSol2	 + IngSol3	 + IngSol4	 + IngSol5
gen IVA = IVA1	 + IVA2	 + IVA3	 + IVA4	 + IVA5
gen JA = jovAcc1	 + jovAcc2	 + jovAcc3	 + jovAcc4	 + jovAcc5
gen IMG = one1	 + one2	 + one3	 + one4	 + one5

local vars "one1 famAcc1 jovAcc1 CM1 IngSol1 IVA1 one2 famAcc2 jovAcc2 CM2 IngSol2 IVA2 one3 famAcc3 jovAcc3 CM3 IngSol3 IVA3 one4 famAcc4 jovAcc4 CM4 IngSol4 IVA4 one5 famAcc5 jovAcc5 CM5 IngSol5 IVA5 CM FA IS IVA JA IMG"

* Iterar sobre cada variable y agregar el prefijo
foreach var of local vars {
    rename `var' SDP_`var'
}

export excel using "SGP_cllpBM.xlsx", firstrow(variables) sheet("sheet1") sheetmodify

