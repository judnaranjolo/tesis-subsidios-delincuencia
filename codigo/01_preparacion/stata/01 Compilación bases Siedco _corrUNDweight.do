* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198



*** Append y arreglo de bases de datos del SIEDCO ***

cd "RUTA_LOCAL/Tesis/Data/SIEDCO"


foreach i in 2019 2020 2021 2022 {
    clear
    *rm temp // remove temporary .dta file
	local csvfiles: dir "`i'" files "*.csv"
	foreach file of local csvfiles {
	    display "`file'"
		preserve
			insheet using "`i'/`file'", clear
			** add syntax here to run on each file**
			save temp, replace
		restore
		append using temp
	}
save "Siedco_`i'.dta", replace
}


foreach i in 2019 2020 2021 2022 {

clear all

use "Siedco_`i'.dta", clear

replace rangodeldia = "1" if rangodeldia == "MADRUGADA"
replace rangodeldia = "2" if rangodeldia == "MAÑANA"
replace rangodeldia = "3" if rangodeldia == "NOCHE"
replace rangodeldia = "4" if rangodeldia == "TARDE"
replace rangodeldia = "5" if rangodeldia == ""


replace sexo = "F" if sexo == "FEMENINO"
replace sexo = "M" if sexo == "MASCULINO"
replace sexo = "U" if sexo == "-"
replace sexo = "U" if sexo == ""

**#
collapse (sum) numerohechos, by(upz Fecha delito rangodeldia sexo)

rename numerohechos nh_t
		   
reshape wide nh, i(upz Fecha delito sexo) j(rangodeldia) string


capture confirm variable nh_t5, exact
    if !_rc {
		display "nh_t5 exists"
   }
   else {
      gen nh_t5 = .
   }	   
	
	
rename (nh_t1 nh_t2 nh_t3 nh_t4 nh_t5) (nh_t1_s nh_t2_s nh_t3_s nh_t4_s nh_t5_s)

reshape wide nh_t1_s nh_t2_s nh_t3_s nh_t4_s nh_t5_s, i(upz Fecha delito ) j(sexo) string

save "Siedco_reshape&clean_`i'.dta", replace
}

clear all 

foreach i in 2019 2020 2021 2022 {
append using "Siedco_reshape&clean_`i'.dta" 
 }

foreach x in nh_t1_sF nh_t2_sF nh_t3_sF nh_t4_sF nh_t1_sM nh_t2_sM nh_t3_sM nh_t4_sM nh_t1_sU nh_t2_sU nh_t3_sU nh_t4_sU nh_t5_sF nh_t5_sM nh_t5_sU{
	replace `x' = 0 if(`x' == .)
}

gen nh_total = nh_t1_sF + nh_t2_sF + nh_t3_sF + nh_t4_sF + nh_t1_sM + nh_t2_sM + nh_t3_sM + nh_t4_sM + nh_t1_sU + nh_t2_sU + nh_t3_sU + nh_t4_sU + nh_t5_sF + nh_t5_sM + nh_t5_sU

gen nh_fem = nh_t1_sF + nh_t2_sF + nh_t3_sF + nh_t4_sF + nh_t5_sF
gen nh_mas = nh_t1_sM + nh_t2_sM + nh_t3_sM + nh_t4_sM + nh_t5_sM

gen month = substr(Fecha, 6, 2)
gen year = substr(Fecha, 1, 4)
gen day = substr(Fecha, 9, 2)

destring day year month, replace
gen edate = mdy(month, day, year)
format edate %d

sort edate

rename upz NOMBRE_UPZ
merge m:1 year NOMBRE_UPZ using "RUTA_LOCAL/Tesis/Data/Procesados/SDP&UPZ_POP.dta", gen(mrg_UPZ_POP)

*** Decisión por tomar *** 
/*

                       UPZ |      Freq.     Percent        Cum.
---------------------------+-----------------------------------
                         - |         30        0.73        0.73
          SIN LOCALIZACION |        257        6.29        7.03
         SIN UPZ CHAPINERO |        757       18.53       25.56
SIN UPZ RAFAEL URIBE URIBE |        774       18.95       44.50
     SIN UPZ SAN CRISTOBAL |        874       21.40       65.90
          SIN UPZ SANTA FE |        368        9.01       74.91
              SIN UPZ SUBA |         45        1.10       76.01
           SIN UPZ USAQUEN |        628       15.37       91.38
              SIN UPZ USME |        352        8.62      100.00
---------------------------+-----------------------------------
                     Total |      4,085      100.00
					 
tab delito upz

existen algunos valores que no se cruzan con la base de datos de UPZ, a priori, estos registros se eliminan de la base de datos. 
*/

drop if mrg_UPZ_POP == 1 
drop mrg_UPZ_POP
save "Siedco_reshape&clean&merge.dta", replace

use "Siedco_reshape&clean&merge.dta", clear

destring CódigoUPZ, replace
tostring CódigoUPZ, gen(CódigoUPZ_str) 
gen UPZ_str = "UPZ" + CódigoUPZ_str

drop CódigoUPZ_str CódigoUPZ

encode UPZ_str, gen(UPZ)
encode delito, gen(delitos)

tab delito
gen DELITO = ""
replace DELITO = "Delitos a la propiedad" if strpos(delito, "HURTO")
replace DELITO = "Violencia intrafamiliar" if delito == "VIOLENCIA INTRAFAMILIAR"
replace DELITO = "Crimenes violentos" if delito == "LESIONES PERSONALES" | delito == "HOMICIDIOS" | delito == "AMENAZAS" 

merge m:1 delito using "Siedco_Ponderadores.dta", gen(mrg_wei)

drop if DELITO == ""

foreach i in nh_t1_sF nh_t2_sF nh_t3_sF nh_t4_sF nh_t5_sF nh_t1_sM nh_t2_sM nh_t3_sM nh_t4_sM nh_t5_sM nh_t1_sU nh_t2_sU nh_t3_sU nh_t4_sU nh_t5_sU nh_total nh_fem nh_mas {
	
	* No ponderadas
	gen DPro_`i' = `i' if DELITO == "Delitos a la propiedad"
	gen DVio_`i' = `i' if DELITO == "Crimenes violentos"
	gen DHog_`i' = `i' if DELITO == "Violencia intrafamiliar"
	
	* Ponderadas según grupo
	gen DProPond_`i' = `i' * peso_propiedad if DELITO == "Delitos a la propiedad" & peso_propiedad < .
	gen DVioPond_`i' = `i' * peso_violentos if DELITO == "Crimenes violentos" & peso_violentos < .
	gen DAllPond_`i' = `i' * peso_total if peso_total < .
}

order TP_LC_CM NMB_LC_CM NOMBRE_UPZ UPZ_str UPZ TP16_HOG TP27_PERSO DELITO Fecha edate year month day
drop delitos delito	
collapse (first) TP16_HOG TP27_PERSO (sum) nh_t1_sF - DAllPond_nh_mas, by(TP_LC_CM NMB_LC_CM NOMBRE_UPZ UPZ_str UPZ  Fecha edate year month day)

tsset UPZ edate, daily
tsfill, full

* rellenar datos de na por grupo: 
* TP_LC_CM NMB_LC_CM NOMBRE_UPZ UPZ_str TP16_HOG TP27_PERSO : UPZ


*net from http://www.sealedenvelope.com/

drop year month day
gen year = year(edate)
gen month = month(edate)
gen day = day(edate)
gen id_upz_year = string(year, "%04.0f") + "_" + string(UPZ)

xfill NOMBRE_UPZ UPZ_str, i(UPZ)

sort NOMBRE_UPZ edate
merge m:1 year NOMBRE_UPZ using "RUTA_LOCAL/Tesis/Data/Procesados/SDP&UPZ_POP.dta", gen(mrg_UPZ_POP) update 

save "Siedco_final_corr.dta", replace



**# Bookmark #1
preserve
use "Siedco_final.dta", clear

merge m:1 UPZ_str using "RUTA_LOCAL/Tesis/Data/SDP/SGP_cllpBM.dta", gen(mrg_SDP)
drop if mrg_SDP == 1 	

drop year month day
gen day = day(edate)
gen month = month(edate)
gen year = year(edate)

collapse (sum) nh_total DPro_nh_total DVio_nh_total DHog_nh_total, by(year TP_LC_CM NMB_LC_CM NOMBRE_UPZ UPZ_str UPZ TP27_PERSO)

reshape wide nh_total DPro_nh_total DVio_nh_total DHog_nh_total, i(TP_LC_CM NMB_LC_CM NOMBRE_UPZ UPZ_str UPZ TP27_PERSO ) j (year)

foreach i in nh_total2019 DPro_nh_total2019 DVio_nh_total2019 DHog_nh_total2019 nh_total2020 DPro_nh_total2020 DVio_nh_total2020 DHog_nh_total2020 nh_total2021 DPro_nh_total2021 DVio_nh_total2021 DHog_nh_total2021 nh_total2022 DPro_nh_total2022 DVio_nh_total2022 DHog_nh_total2022 {
	gen `i'_p = (`i' / TP27_PERSO)* 10000
}

save "Delitos_tipo_upz.dta", replace

use "Siedco_final.dta", clear

drop year month day
gen day = day(edate)
gen month = month(edate)
gen year = year(edate)

collapse (sum) nh_total DPro_nh_total DVio_nh_total DHog_nh_total TP27_PERSO, by(year month)

foreach i in nh_total DPro_nh_total DVio_nh_total DHog_nh_total {
	gen `i'_p = (`i' / TP27_PERSO)* 10000
}

export excel using "Delitos_tipo_t.xlsx", firstrow(variables) replace

restore





****
**# Bookmark #1
**# Bookmark #2
****
****
****



*** Revisar: ***
/*
vale la pena revisar los registros que no pegan, más allá de las diferencias temporales (edate)


  CMIUUPLA | Master on  Using onl  Matched ( |     Total
-----------+---------------------------------+----------
      UPR1 |     1,339          0          0 |     1,339 
      UPR3 |     1,339          0          0 |     1,339 
      UPR4 |     1,339          0          0 |     1,339 
      UPR5 |     1,339          0          0 |     1,339 
      UPZ0 |         0        808          0 |       808 


al respecto vale la pena resaltar que UPR# corresponde a las unidades de planeamiento rural ()
https://www.sdp.gov.co/sites/default/files/tomo_3._poblacion_pot_2020_version_2.pdf
pag 99


por ahora se ignorarán estas unidades rurales
*/

drop if mrg_montos == 2
drop if CMIUUPLA == "UPR1" | CMIUUPLA == "UPR3" | CMIUUPLA == "UPR4" | CMIUUPLA == "UPR5" 


merge m:1 CMIUUPLA using "RUTA_LOCAL/Tesis/Data/SDP/hogares_sdp22.dta", gen(mrg_sdp)


*** Revisar: ***
/*

queda por revisar si efectivamente en la base de SDP no se encuentra la UPZ3 – Guaymaral, segun como se vizualiza ahora la información parece ser así. 

. tab CMIUUPLA if mrg_sdp == 1

   CMIUUPLA |      Freq.     Percent        Cum.
------------+-----------------------------------
       UPZ3 |      1,339      100.00      100.00
------------+-----------------------------------
      Total |      1,339      100.00

	  
así mismo se encuentra un missing en UPZ de SDP	  
.  tab CMIUUPLA if mrg_sdp == 2

   CMIUUPLA |      Freq.     Percent        Cum.
------------+-----------------------------------
       UPZ. |          1      100.00      100.00
------------+-----------------------------------
      Total |          1      100.00


por ahora, eliminan estos registros
*/

drop if mrg_sdp == 1 |  mrg_sdp == 1

* Monto, one: correponde a los montos y numero de transacciones realizados
foreach x in nh_total Monto1 Monto2 Monto3 Monto4 Monto5 one1 one2 one3 one4 one5 count1 count2 count3 count4 count5 TP27_PERSO TP16_HOG {
	replace `x' = 0 if(`x' == .)
}

gen Monto = Monto1 + Monto2 + Monto3 + Monto4 + Monto5
gen one = one1 + one2 + one3 + one4 + one5
gen count = count1 + count2 + count3 + count4 + count5

*v2 monto por transaccion promedio en la UPZ día.
gen Monto_pTx = Monto / one

*v3 monto por hogar beneficiado
gen Monto_pHB = Monto / count

*v4 monto por hogar 
gen Monto_pH = Monto / TP16_HOG

*v4 monto por persona
gen Monto_pP = Monto / TP16_HOG


*v5 monto por hogar beneficiado
gen Tx_pHB = one / count
*** → de esto se puede construir una versión más fiable, i.e. el porcentaje de tx de los hogares beneficiados ese mismo mes. esto en ultimas es un indice de acumulaicón de las transacciones por ciclo de IMG


*v4 monto por hogar 
gen Tx_pH = one / TP16_HOG

*v4 monto por persona
gen Tx_pP = one / TP16_HOG




*monto está en millones
gen mark_gap = 1 if Tx_pHB > .2
sort UPLCod edate
by UPLCod: replace mark_gap = mark_gap[_n-1] +1 if missing(mark_gap)
sum mark_gap

gen tx_GR1 = one1 /  count1
gen tx_GR2 = one2 /  count2
gen tx_GR3 = one3 /  count3
gen tx_GR4 = one4 /  count4
gen tx_GR5 = one5 /  count5

foreach x in tx_GR1 tx_GR2 tx_GR3 tx_GR4 tx_GR5 {
	replace `x' = 0 if(`x' == .)
}

gen week_d=dow(edate)

egen tx_GR1_a = max(tx_GR1), by(year month UPLCod)
egen tx_GR2_a = max(tx_GR2), by(year month UPLCod)
egen tx_GR3_a = max(tx_GR3), by(year month UPLCod)
egen tx_GR4_a = max(tx_GR4), by(year month UPLCod)
egen tx_GR5_a = max(tx_GR5), by(year month UPLCod)

gen tx_GR = tx_GR1_a + tx_GR2_a + tx_GR3_a + tx_GR4_a + tx_GR5_a


egen Monto1a = sum(Monto1), by(year month UPLCod)
egen Monto2a = sum(Monto2), by(year month UPLCod)
egen Monto3a = sum(Monto3), by(year month UPLCod)
egen Monto4a = sum(Monto4), by(year month UPLCod)
egen Monto5a = sum(Monto5), by(year month UPLCod)


gen Monto1b = Monto1a / count1
gen Monto2b = Monto2a / count2
gen Monto3b = Monto3a / count3
gen Monto4b = Monto4a / count4
gen Monto5b = Monto5a / count5

foreach x in Monto1b Monto2b Monto3b Monto4b Monto5b {
	replace `x' = 0 if(`x' == .)
}

foreach x in tx_GR1_a tx_GR2_a tx_GR3_a tx_GR4_a {
	replace `x' = 1 if(`x' >=1)
}


egen Montoa = sum(Monto), by(year month UPLCod)
gen Montob = (Monto1b + Monto2b + Monto3b + Monto4b + Monto5b) / 5 

gen nh_total_a = nh_total / TP27_PERSO
replace nh_total_a = nh_total_a * 10000

drop if edate > date("20220630","YMD")

gen mark_gapb = 0 if mark_gap > 40
replace mark_gapb = 1 if mark_gap == 1 | mark_gap == 2
replace mark_gapb = 2 if mark_gap > 2 & mark_gap <= 7
replace mark_gapb = 3 if mark_gap > 7 & mark_gap <= 20
replace mark_gapb = 4 if mark_gap > 20 & mark_gap <= 40

*ssc install reghdfe
reghdfe nh_total Monto1 Monto2 Monto3 Monto4 mark_gap if year >= 2020, absorb(UPLCod year month week_d ) 
save "Delitos_propiedad.dta", replace
*export excel using "Data\SIEDCO\Delitos_propiedad.xlsx", firstrow(variables) replace
*save "Violencia_intrafamiliar.dta", replace
*export excel using "RUTA_LOCAL/Tesis/Data/SIEDCO/Violencia_intrafamiliar.xlsx", firstrow(variables) replace
*save "Crimenes_violentos.dta", replace
*export excel using "RUTA_LOCAL/Tesis/Data/SIEDCO/Crimenes_violentos.xlsx", firstrow(variables) replace

*save "Delitos.dta", replace
*export excel using "RUTA_LOCAL/Tesis/Data/SIEDCO/Delitos.xlsx", firstrow(variables)
**#
use "Delitos_propiedad.dta", clear

global x "i.week_d i.month i.year i.UPLCod"
global xb "mark_gap i.week_d month##year i.UPLCod"

encode CMIUUPLA, generate(UPLCodigo2)
xtset UPLCodigo2 edate
tsset UPLCodigo2 edate
spbalance, balance

sum mark_gapb

ivreg2 nh_total_a $xb (Montob = tx_GR1_a tx_GR2_a tx_GR3_a tx_GR4_a), robust cluster(UPLCod) 

*outreg2 using reg01.xls, replace ctitle(IV 1) keep(i.mark_gapb Montob) addstat(Underidentification test Kleibergen-Paap, e(idstat), Weak identification test Cragg-Donald, e(widstat)) addtext(UPZ FE, YES,YMES FE, YES, day_w FE, YES) nocons  

ivreg2 nh_total_a $xb (Monto1b Monto2b Monto3b Monto4b Monto5b = tx_GR1_a tx_GR2_a tx_GR3_a tx_GR4_a tx_GR5_a) if year >= 2021 & year <=2022, robust

*outreg2 using reg01.xls, append ctitle(IV 2) keep(i.mark_gapb Monto1b Monto2b Monto3b Monto4b Monto5b) addstat(Underidentification test Kleibergen-Paap, e(idstat), Weak identification test Cragg-Donald, e(widstat)) addtext(UPZ FE, YES,YMES FE, YES, day_w FE, YES) nocons



use "Violencia_intrafamiliar.dta", clear

global x "i.week_d i.month i.year i.UPlCod"
global xb "i.mark_gapb i.week_d month##year i.UPlCod"

encode UPlCodigo, generate(UPlCodigo2)
xtset UPlCodigo2 edate
tsset UPlCodigo2 edate
spbalance, balance

ivreg2 nh_total_a $xb (Montob = tx_GR1_a tx_GR2_a tx_GR3_a tx_GR4_a), robust cluster(UPlCod) 

outreg2 using reg01.xls, append ctitle(IV 1) keep(i.mark_gapb Montob) addstat(Underidentification test Kleibergen-Paap, e(idstat), Weak identification test Cragg-Donald, e(widstat)) addtext(UPZ FE, YES,YMES FE, YES, day_w FE, YES) nocons

ivreg2 nh_total_a $xb (Monto1b Monto2b Monto3b Monto4b Monto5b = tx_GR1_a tx_GR2_a tx_GR3_a tx_GR4_a tx_GR5_a), robust

outreg2 using reg01.xls, append ctitle(IV 2) keep(i.mark_gapb Monto1b Monto2b Monto3b Monto4b Monto5b) addstat(Underidentification test Kleibergen-Paap, e(idstat), Weak identification test Cragg-Donald, e(widstat)) addtext(UPZ FE, YES,YMES FE, YES, day_w FE, YES) nocons  





use "Crimenes_violentos.dta", clear

global x "i.week_d i.month i.year i.UPlCod"
global xb "i.mark_gapb i.week_d month##year i.UPlCod"

encode UPlCodigo, generate(UPlCodigo2)
xtset UPlCodigo2 edate
tsset UPlCodigo2 edate
spbalance, balance

ivreg2 nh_total_a $xb (Montob = tx_GR1_a tx_GR2_a tx_GR3_a tx_GR4_a), robust cluster(UPlCod) 

outreg2 using reg01.xls, append ctitle(IV 1) keep(i.mark_gapb Montob) addstat(Underidentification test Kleibergen-Paap, e(idstat), Weak identification test Cragg-Donald, e(widstat)) addtext(UPZ FE, YES,YMES FE, YES, day_w FE, YES) nocons

ivreg2 nh_total_a $xb (Monto1b Monto2b Monto3b Monto4b Monto5b = tx_GR1_a tx_GR2_a tx_GR3_a tx_GR4_a tx_GR5_a), robust

outreg2 using reg01.xls, append ctitle(IV 2) keep(i.mark_gapb Monto1b Monto2b Monto3b Monto4b Monto5b) addstat(Underidentification test Kleibergen-Paap, e(idstat), Weak identification test Cragg-Donald, e(widstat)) addtext(UPZ FE, YES,YMES FE, YES, day_w FE, YES) nocons


use "Delitos.dta", clear

global x "i.week_d i.month i.year i.UPlCod"
global xb "i.mark_gapb i.week_d i.month i.year i.UPlCod"



encode UPlCodigo, generate(UPlCodigo2)
xtset UPlCodigo2 edate
tsset UPlCodigo2 edate
spbalance, balance

ivreg2 nh_total_a $xb (Montob = tx_GR1_a tx_GR2_a tx_GR3_a tx_GR4_a), robust cluster(UPlCod) 

outreg2 using reg01.xls, append ctitle(IV 1) keep(i.mark_gapb Montob) addstat(Underidentification test Kleibergen-Paap, e(idstat), Weak identification test Cragg-Donald, e(widstat)) addtext(UPZ FE, YES,YMES FE, YES, day_w FE, YES) nocons

ivreg2 nh_total_a $xb (Monto1b Monto2b Monto3b Monto4b Monto5b = tx_GR1_a tx_GR2_a tx_GR3_a tx_GR4_a tx_GR5_a), robust

outreg2 using reg01.xls, append ctitle(IV 2) keep(i.mark_gapb Monto1b Monto2b Monto3b Monto4b Monto5b) addstat(Underidentification test Kleibergen-Paap, e(idstat), Weak identification test Cragg-Donald, e(widstat)) addtext(UPZ FE, YES,YMES FE, YES, day_w FE, YES) nocons

