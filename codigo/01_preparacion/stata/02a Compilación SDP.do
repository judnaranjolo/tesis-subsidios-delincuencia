* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198


clear all 

cd "RUTA_LOCAL/Tesis/Data"

use "RUTA_LOCAL/Tesis/Data/SDIS/Update 2024/20230227_BM_SDIS_Ciclo1.dta", clear

decode RSH_grupo_S4, generate(RSH_grupo_S4_labels)
decode SIS_hog_PrNacion, gen(Hog_PrNacion)
tab RSH_grupo_S4_labels

gen GRU = 1 if RSH_grupo_S4_labels == "1. SISBEN IV - A" | RSH_grupo_S4_labels ==  "2. SISBEN IV - B"
replace GRU = 2 if RSH_grupo_S4_labels == "3. SISBEN IV - C"
replace GRU = 3 if RSH_grupo_S4_labels == "5. SISBEN III <=30.56"
replace GRU = 4 if RSH_grupo_S4_labels == "6. SISBEN III >30.56 y <=54.86"
replace GRU = 5 if RSH_grupo_S4_labels == "4. SISBEN IV - D"
replace GRU = 6 if GR == .

collapse (first) SIS_hog_nacion_IS SIS_hog_nacion_FEA SIS_hog_nacion_JEA SIS_hog_nacion_IVA SIS_hog_nacion_CM Hog_PrNacion RSH_grupo_S4_labels SIS_gr_sisben GRU, by( SIS_codigo_UPZ SIS_nom_upz RSH_id_hogar )

gen IMG_V_jun21 = 1 if SIS_gr_sisben <= 7 & GRU == 2
recode IMG_V_jun21 (mis = 0)

split Hog_PrNacion, parse(" ")

rename (Hog_PrNacion1 Hog_PrNacion2 Hog_PrNacion3 Hog_PrNacion4 Hog_PrNacion5) (famAcc jovAcc CM IngSol IVA) 

foreach i in famAcc jovAcc CM IngSol IVA{
	replace  `i' = "1" if `i' != "0"
	destring `i', replace 
}

rename RSH_id_hogar id
merge 1:1 id using "RUTA_LOCAL/Tesis/Data/SDP/SDP_hog22.dta", gen(mrg_hog22may)

recode famAcc jovAcc CM IngSol IVA SDP_22_famAcc SDP_22_jovAcc SDP_22_CM SDP_22_IngSol SDP_22_IVA (mis = 0)

replace famAcc = 1 if famAcc == 1 | SDP_22_famAcc == 1
replace jovAcc = 1 if jovAcc == 1 | SDP_22_jovAcc == 1
replace CM = 1 if CM == 1 | SDP_22_CM == 1
replace IngSol = 1 if IngSol == 1 | SDP_22_IngSol == 1
replace IVA = 1 if IVA == 1 | SDP_22_IVA == 1

tab GRU GR, m
replace GRU = GR if GRU == . & (GR == 3 | GR == 4 |  GR == 6 )
drop if GRU == . 

gen one = 1

replace SIS_codigo_UPZ = cod_upz if SIS_codigo_UPZ == .

collapse (sum) one famAcc jovAcc CM IngSol IVA IMG_V_jun21 , by(SIS_codigo_UPZ GRU)

rename SIS_codigo_UPZ cod_upz
drop if cod_upz == . 

tostring cod_upz, gen(UPZ_str)
drop cod_upz
replace UPZ_str = "UPZ" + UPZ_str

reshape wide one famAcc jovAcc CM IngSol IVA IMG_V_jun21, i(UPZ_str) j(GRU)

recode one1 famAcc1 jovAcc1 CM1 IngSol1 IVA1 IMG_V_jun211 one2 famAcc2 jovAcc2 CM2 IngSol2 IVA2 IMG_V_jun212 one3 famAcc3 jovAcc3 CM3 IngSol3 IVA3 IMG_V_jun213 one4 famAcc4 jovAcc4 CM4 IngSol4 IVA4 IMG_V_jun214 one5 famAcc5 jovAcc5 CM5 IngSol5 IVA5 IMG_V_jun215 one6 famAcc6 jovAcc6 CM6 IngSol6 IVA6 IMG_V_jun216 (mis = 0)

gen CM = CM1 + CM2 + CM3 + CM4 + CM5 + CM6
gen FA = famAcc1 + famAcc2 + famAcc3 + famAcc4 + famAcc5 + famAcc6
gen IS = IngSol1 + IngSol2 + IngSol3 + IngSol4 + IngSol5 + IngSol6
gen IVA = IVA1 + IVA2 + IVA3 + IVA4 + IVA5 + IVA6
gen JA = jovAcc1 + jovAcc2 + jovAcc3 + jovAcc4 + jovAcc5 + jovAcc6
gen IMG = one1 + one2 + one3 + one4 + one5 + one6

local vars "one1 famAcc1 jovAcc1 CM1 IngSol1 IVA1 IMG_V_jun211 one2 famAcc2 jovAcc2 CM2 IngSol2 IVA2 IMG_V_jun212 one3 famAcc3 jovAcc3 CM3 IngSol3 IVA3 IMG_V_jun213 one4 famAcc4 jovAcc4 CM4 IngSol4 IVA4 IMG_V_jun214 one5 famAcc5 jovAcc5 CM5 IngSol5 IVA5 IMG_V_jun215 one6 famAcc6 jovAcc6 CM6 IngSol6 IVA6 IMG_V_jun216 CM FA IS IVA JA IMG"

foreach var of local vars {
    rename `var' SDP_`var'
}

save "SDP\\SGP_cllpBM.dta", replace
export excel using "SDP\\SGP_cllpBM.xlsx", firstrow(variables) replace
