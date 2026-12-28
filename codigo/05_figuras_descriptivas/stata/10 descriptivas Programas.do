* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198


cd "RUTA_LOCAL/Tesis/Data"

use "SDP\BM_IMG.dta", clear 

gen pers = 1 
collapse (sum) ciclo1_22 ciclo2_22 ciclo3_22 ciclo4_22 ciclo5_22 ciclo6_22 ciclo7_22 ciclo8_22 ciclo9_22 pers, by(id grupos prnacion22)

recode ciclo1_22 ciclo2_22 ciclo3_22 ciclo4_22 ciclo5_22 ciclo6_22 ciclo7_22 ciclo8_22 ciclo9_22 pers (mis = 0)

gen one = ciclo1_22 + ciclo2_22 + ciclo3_22 /*+ ciclo4_22 + ciclo5_22 + ciclo6_22 + ciclo7_22 + ciclo8_22 + ciclo9_22*/
replace one = 1 if one >= 1

split prnacion22, parse("")

foreach i in prnacion221 prnacion222 prnacion223 prnacion224 prnacion225{
	tab `i'
}

rename (prnacion221 prnacion222 prnacion223 prnacion224 prnacion225) (FA JA CM IS IVA)

gen Hog = 1 

gen n_prog = 0 
replace n_prog = n_prog + 1 if one != 0
replace n_prog = n_prog + 1 if FA != "0"
replace n_prog = n_prog + 1 if JA != "0"
replace n_prog = n_prog + 1 if CM != "0"
replace n_prog = n_prog + 1 if IS != "0"
replace n_prog = n_prog + 1 if IVA != "0"

tab n_prog if one == 1
tab n_prog

tab grupos one if one ==1 , m 
tab grupos IS if IS != "0", m 
tab grupos IVA if IVA != "0", m 
tab grupos FA if FA != "0", m 
tab grupos CM if CM != "0", m 
tab grupos JA if JA != "0", m 

table one, statistic(sum Hog pers)
table IS, statistic(sum Hog pers)
table IVA, statistic(sum Hog pers)
table FA, statistic(sum Hog pers)
table CM, statistic(sum Hog pers)
table JA, statistic(sum Hog pers)

foreach i in FA JA CM IS IVA{
	replace `i' = "1" if `i' != "0"
	destring `i', replace
	}



collapse (sum) one FA JA CM IS IVA Hog , by(grupos)




cd "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse"

use "CM.dta", clear

gen prog = ""
replace prog = "CM"	
append using "FA.dta", gen(app_1) 
replace prog = "FA" if prog == ""	

append using "IS.dta", gen(app_2) 
replace prog = "IS" if prog == ""	

append using "JA.dta", gen(app_3) 
replace prog = "JA" if prog == ""	

append using "IVA.dta", gen(app_4) 
replace prog = "IVA" if prog == ""	

append using "SIDS_IMG.dta", gen(app_5) 
replace prog = "IMG" if prog == ""	

replace VALOR_PROGRAMADO = VALORPROGRAMADO if VALOR_PROGRAMADO == . 
drop VALORPROGRAMADO

drop app_1 app_2 app_3 app_4 app_5
export excel using "Cll_mes.xlsx", firstrow(variables) sheet("sheet1") sheetmodify

