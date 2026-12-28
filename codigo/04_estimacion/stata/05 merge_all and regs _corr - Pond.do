* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198

cd "RUTA_LOCAL/Tesis/Data/SIEDCO"

/*
ssc install estout
ssc install reghdfe
ssc install xtevent
ssc install ftools
ssc install outreg2
ssc install ivreghdfe
*/

use "Siedco_final_corr.dta", clear

*Se eliminan las Unidades de planeación rural, y la UPZ 3
drop if UPZ_str == "1" | UPZ_str == "2" | UPZ_str == "3" | UPZ_str == "4" | UPZ_str == "5" /*  | UPZ_str == "UPZ3" | UPZ_str == "UPZ61"*/

merge m:1 UPZ_str using "RUTA_LOCAL/Tesis/Data/SDP/SGP_cllpBM.dta", gen(mrg_SDP)
*drop if mrg_SDP == 1 	
drop if mrg_SDP == 2

* se pierde la información de septiembre del 22 en adelante por indisponibilidad de información por parte del SIEDCO
drop Fecha
rename (UPZ_str edate) (COD_UPZ Fecha) 
merge 1:1 COD_UPZ Fecha using "RUTA_LOCAL/Tesis/Data/SDIS/SDIS_cllp_final.dta", gen(mrg_IMG)

tab COD_UPZ year if mrg_IMG == 2
drop if mrg_IMG == 2 

merge 1:1 COD_UPZ Fecha using "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/CM_cll_final.dta", gen(mrg_CM)

tab COD_UPZ year if mrg_CM == 2
drop if mrg_CM == 2
* lo qu eno cruza corresponde a zonas rurales 	

merge 1:1 COD_UPZ Fecha using "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/JA_cll_final.dta", gen(mrg_JA)

tab COD_UPZ year if mrg_JA == 2
drop if mrg_JA == 2

merge 1:1 COD_UPZ Fecha using "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/FA_cll_final.dta", gen(mrg_FA)

drop if year == 2018 
tab COD_UPZ year if mrg_FA == 2
drop if mrg_FA == 2 	 	

merge 1:1 COD_UPZ Fecha using "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/IVA_cll_final.dta", gen(mrg_IVA)

tab COD_UPZ year if mrg_IVA == 2
drop if mrg_IVA == 2 	

merge 1:1 COD_UPZ Fecha using "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/IS_cll_final.dta", gen(mrg_IS)

tab COD_UPZ year if mrg_IS == 2
drop if mrg_IS == 2

drop mrg_CM mrg_FA mrg_IMG mrg_IS mrg_IVA mrg_JA mrg_SDP

recode nh_t1_sF - DHog_nh_mas (mis = 0)

recode IMG_one_1_H - IS_one (mis = 0)

gen week_d=dow(Fecha)
replace month = month(Fecha)
replace year = year(Fecha)
replace day = day(Fecha)

gen YM = mofd(Fecha)  
format YM %tm         

merge m:1 YM using "RUTA_LOCAL/Tesis/Data/BanRep/def.dta", gen(mrg_BR)
drop if mrg_BR == 2

foreach i in IMG_Monto_1_H IMG_Monto_2_H IMG_Monto_3_H IMG_Monto_4_H IMG_Monto_5_H IMG_Monto_1_M IMG_Monto_2_M IMG_Monto_3_M IMG_Monto_4_M IMG_Monto_5_M Monto_1_N Monto_2_N Monto_3_N Monto_4_N Monto_5_N IMG_Monto_H IMG_Monto_M IMG_Monto_1 IMG_Monto_2 IMG_Monto_3 IMG_Monto_4 IMG_Monto_5 IMG_Monto CM_Monto_1_H CM_Monto_2_H CM_Monto_3_H CM_Monto_4_H CM_Monto_5_H CM_Monto_1_M CM_Monto_2_M CM_Monto_3_M CM_Monto_4_M CM_Monto_5_M CM_Monto_H CM_Monto_M CM_Monto_1 CM_Monto_2 CM_Monto_3 CM_Monto_4 CM_Monto_5 CM_Monto JA_Monto_1_H JA_Monto_2_H JA_Monto_3_H JA_Monto_4_H JA_Monto_5_H JA_Monto_1_M JA_Monto_2_M JA_Monto_3_M JA_Monto_4_M JA_Monto_5_M JA_Monto_H JA_Monto_M JA_Monto_1 JA_Monto_2 JA_Monto_3 JA_Monto_4 JA_Monto_5 JA_Monto FA_Monto_1_H FA_Monto_3_H FA_Monto_4_H FA_Monto_5_H FA_Monto_1_M FA_Monto_3_M FA_Monto_4_M FA_Monto_5_M FA_Monto_H FA_Monto_M FA_Monto_1 FA_Monto_3 FA_Monto_4 FA_Monto_5 FA_Monto IVA_Monto_1_H IVA_Monto_2_H IVA_Monto_3_H IVA_Monto_4_H IVA_Monto_5_H IVA_Monto_1_M IVA_Monto_2_M IVA_Monto_3_M IVA_Monto_4_M IVA_Monto_5_M IVA_Monto_H IVA_Monto_M IVA_Monto_1 IVA_Monto_2 IVA_Monto_3 IVA_Monto_4 IVA_Monto_5 IVA_Monto IS_Monto_3_H IS_Monto_4_H IS_Monto_5_H IS_Monto_3_M IS_Monto_4_M IS_Monto_5_M IS_Monto_H IS_Monto_M IS_Monto_3 IS_Monto_4 IS_Monto_5 IS_Monto{
	replace `i' = `i' * Deflactor
}

save "RUTA_LOCAL/Tesis/Data/Procesados/Base_final.dta", replace

*ssc install winsor2 
**# Bookmark #1


*Programas nación /2

use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final.dta", clear

*drop if year == 2019

*los delitos se pasan a una tasa por cada 1000 habitantes (delito x día X 1000 habitantes)

foreach i in nh_t1_sF nh_t2_sF nh_t3_sF nh_t4_sF nh_t5_sF nh_t1_sM nh_t2_sM nh_t3_sM nh_t4_sM nh_t5_sM nh_t1_sU nh_t2_sU nh_t3_sU nh_t4_sU nh_t5_sU nh_total nh_fem nh_mas DPro_nh_t1_sF DVio_nh_t1_sF DHog_nh_t1_sF DPro_nh_t2_sF DVio_nh_t2_sF DHog_nh_t2_sF DPro_nh_t3_sF DVio_nh_t3_sF DHog_nh_t3_sF DPro_nh_t4_sF DVio_nh_t4_sF DHog_nh_t4_sF DPro_nh_t5_sF DVio_nh_t5_sF DHog_nh_t5_sF DPro_nh_t1_sM DVio_nh_t1_sM DHog_nh_t1_sM DPro_nh_t2_sM DVio_nh_t2_sM DHog_nh_t2_sM DPro_nh_t3_sM DVio_nh_t3_sM DHog_nh_t3_sM DPro_nh_t4_sM DVio_nh_t4_sM DHog_nh_t4_sM DPro_nh_t5_sM DVio_nh_t5_sM DHog_nh_t5_sM DPro_nh_t1_sU DVio_nh_t1_sU DHog_nh_t1_sU DPro_nh_t2_sU DVio_nh_t2_sU DHog_nh_t2_sU DPro_nh_t3_sU DVio_nh_t3_sU DHog_nh_t3_sU DPro_nh_t4_sU DVio_nh_t4_sU DHog_nh_t4_sU DPro_nh_t5_sU DVio_nh_t5_sU DHog_nh_t5_sU DPro_nh_total DVio_nh_total DHog_nh_total DPro_nh_fem DVio_nh_fem DHog_nh_fem DPro_nh_mas DVio_nh_mas DHog_nh_mas /*ponderados*/ DProPond_nh_t1_sF DVioPond_nh_t1_sF DAllPond_nh_t1_sF DProPond_nh_t2_sF DVioPond_nh_t2_sF DAllPond_nh_t2_sF DProPond_nh_t3_sF DVioPond_nh_t3_sF DAllPond_nh_t3_sF DProPond_nh_t4_sF DVioPond_nh_t4_sF DAllPond_nh_t4_sF DProPond_nh_t5_sF DVioPond_nh_t5_sF DAllPond_nh_t5_sF DProPond_nh_t1_sM DVioPond_nh_t1_sM DAllPond_nh_t1_sM DProPond_nh_t2_sM DVioPond_nh_t2_sM DAllPond_nh_t2_sM DProPond_nh_t3_sM DVioPond_nh_t3_sM DAllPond_nh_t3_sM DProPond_nh_t4_sM DVioPond_nh_t4_sM DAllPond_nh_t4_sM DProPond_nh_t5_sM DVioPond_nh_t5_sM DAllPond_nh_t5_sM DProPond_nh_t1_sU DVioPond_nh_t1_sU DAllPond_nh_t1_sU DProPond_nh_t2_sU DVioPond_nh_t2_sU DAllPond_nh_t2_sU DProPond_nh_t3_sU DVioPond_nh_t3_sU DAllPond_nh_t3_sU DProPond_nh_t4_sU DVioPond_nh_t4_sU DAllPond_nh_t4_sU DProPond_nh_t5_sU DVioPond_nh_t5_sU DAllPond_nh_t5_sU DProPond_nh_total DVioPond_nh_total DAllPond_nh_total DProPond_nh_fem DVioPond_nh_fem DAllPond_nh_fem DProPond_nh_mas DVioPond_nh_mas DAllPond_nh_mas{
	gen `i'_p = (`i'/TP27_PERSO) * 1000
}

foreach i in nh_t1_sF nh_t2_sF nh_t3_sF nh_t4_sF nh_t5_sF nh_t1_sM nh_t2_sM nh_t3_sM nh_t4_sM nh_t5_sM nh_t1_sU nh_t2_sU nh_t3_sU nh_t4_sU nh_t5_sU nh_total nh_fem nh_mas DPro_nh_t1_sF DVio_nh_t1_sF DHog_nh_t1_sF DPro_nh_t2_sF DVio_nh_t2_sF DHog_nh_t2_sF DPro_nh_t3_sF DVio_nh_t3_sF DHog_nh_t3_sF DPro_nh_t4_sF DVio_nh_t4_sF DHog_nh_t4_sF DPro_nh_t5_sF DVio_nh_t5_sF DHog_nh_t5_sF DPro_nh_t1_sM DVio_nh_t1_sM DHog_nh_t1_sM DPro_nh_t2_sM DVio_nh_t2_sM DHog_nh_t2_sM DPro_nh_t3_sM DVio_nh_t3_sM DHog_nh_t3_sM DPro_nh_t4_sM DVio_nh_t4_sM DHog_nh_t4_sM DPro_nh_t5_sM DVio_nh_t5_sM DHog_nh_t5_sM DPro_nh_t1_sU DVio_nh_t1_sU DHog_nh_t1_sU DPro_nh_t2_sU DVio_nh_t2_sU DHog_nh_t2_sU DPro_nh_t3_sU DVio_nh_t3_sU DHog_nh_t3_sU DPro_nh_t4_sU DVio_nh_t4_sU DHog_nh_t4_sU DPro_nh_t5_sU DVio_nh_t5_sU DHog_nh_t5_sU DPro_nh_total DVio_nh_total DHog_nh_total DPro_nh_fem DVio_nh_fem DHog_nh_fem DPro_nh_mas DVio_nh_mas DHog_nh_mas{ 
	foreach j in "" _p{
		bys UPZ: egen promedio_UPZ = mean(`i'`j') if year == 2019
		bys UPZ: egen promedio1_UPZ = mean(promedio_UPZ)
		gen `i'`j'_19 = promedio1_UPZ 
		drop promedio_UPZ promedio1_UPZ
		}
	}
	

*drop if year == 2019


gen week = .
replace week = 1 if day <= 7
replace week = 2 if day > 7 & day <= 14
replace week = 3 if day > 14 & day <= 21
replace week = 4 if day > 21

gen one = IMG_one + CM_one + JA_one + FA_one + IVA_one + IS_one
gen Monto = IMG_Monto + CM_Monto + JA_Monto + FA_Monto + IVA_Monto + IS_Monto 
gen one_M = IMG_one_M + CM_one_M + JA_one_M + FA_one_M + IVA_one_M + IS_one_M
gen Monto_M = IMG_Monto_M + CM_Monto_M + JA_Monto_M + FA_Monto_M + IVA_Monto_M + IS_Monto_M

**** 
*Cambios en los umbrales 

*gen IMG_u1 = 1 if Fecha >= date("20200301", "YMD") & Fecha <= date("20200131", "YMD")

*gen IMG_u2 = 1 if Fecha >= date("20210201", "YMD") & Fecha <= date("20210631", "YMD")

*gen IMG_u3 = 1 if Fecha >= date("20210701", "YMD") & Fecha <= date("20220831", "YMD")
*recode IMG_u1 IMG_u2 IMG_u3 (mis = 0)

*prepandemia Potenciales ** finalmente no se usa
replace SDP_one1 = 0 if Fecha < date("20200301", "YMD")
replace SDP_one2 = 0 if Fecha < date("20200301", "YMD")
replace SDP_one3 = 0 if Fecha < date("20200301", "YMD")
replace SDP_one4 = 0 if Fecha < date("20200301", "YMD")
replace SDP_one5 = 0 if Fecha < date("20200301", "YMD")
replace SDP_one6 = 0 if Fecha < date("20200301", "YMD")
replace SDP_IMG = 0 if Fecha < date("20200301", "YMD")

replace SDP_IngSol1 = 0 if Fecha < date("20200301", "YMD")
replace SDP_IngSol2 = 0 if Fecha < date("20200301", "YMD")
replace SDP_IngSol3 = 0 if Fecha < date("20200301", "YMD")
replace SDP_IngSol4 = 0 if Fecha < date("20200301", "YMD")
replace SDP_IngSol5 = 0 if Fecha < date("20200301", "YMD")
replace SDP_IngSol6 = 0 if Fecha < date("20200301", "YMD")
replace SDP_IS = 0 if Fecha < date("20200301", "YMD")

*** Ingreso Solidario
replace SDP_IngSol1 = SDP_IngSol1 if Fecha >= date("20200301", "YMD") & Fecha <= date("20221231", "YMD")
replace SDP_IngSol2 = SDP_IngSol2 if Fecha >= date("20200301", "YMD") & Fecha <= date("20211231", "YMD")
replace SDP_IngSol3 = SDP_IngSol3 if Fecha >= date("20200301", "YMD") & Fecha <= date("20211231", "YMD")
replace SDP_IngSol4 = SDP_IngSol4 if Fecha >= date("20200301", "YMD") & Fecha <= date("20211231", "YMD")
replace SDP_IngSol5 = 0 
replace SDP_IngSol6 = 0 

replace SDP_IngSol1 = SDP_IngSol1 if Fecha >= date("20220301", "YMD") & Fecha<= date("20231231", "YMD")
replace SDP_IngSol2 = SDP_IngSol2 if Fecha >= date("20220301", "YMD") & Fecha<= date("20231231", "YMD")
replace SDP_IngSol3 = SDP_IngSol3 if Fecha >= date("20220301", "YMD") & Fecha<= date("20231231", "YMD")
replace SDP_IngSol4 = SDP_IngSol4 if Fecha >= date("20220301", "YMD") & Fecha<= date("20231231", "YMD")

*ingreso Solidario

*marzo del 2020 a Ene del 2021
replace SDP_one1 = SDP_one1 if Fecha >= date("20200301", "YMD") & Fecha <= date("20210131", "YMD")
replace SDP_one2 = SDP_one2 if Fecha >= date("20200301", "YMD") & Fecha <= date("20210131", "YMD")
replace SDP_one3 = 0 if Fecha >= date("20200301", "YMD") & Fecha <= date("20210131", "YMD")
replace SDP_one4 = 0 if Fecha >= date("20200301", "YMD") & Fecha <= date("20210131", "YMD")
replace SDP_one5 = 0 if Fecha >= date("20200301", "YMD") & Fecha <= date("20210131", "YMD")
replace SDP_one6 = 0 if Fecha >= date("20200301", "YMD") & Fecha <= date("20210131", "YMD")

*feb del 2021 a may del 2021
replace SDP_one1 = SDP_one1 if Fecha >= date("20210201", "YMD") & Fecha <= date("20210531", "YMD")
replace SDP_one2 = 0 if Fecha >= date("20210201", "YMD") & Fecha <= date("20210531", "YMD")
replace SDP_one3 = 0 if Fecha >= date("20210201", "YMD") & Fecha <= date("20210531", "YMD")
replace SDP_one4 = 0 if Fecha >= date("20210201", "YMD") & Fecha <= date("20210531", "YMD")
replace SDP_one5 = 0 if Fecha >= date("20210201", "YMD") & Fecha <= date("20210531", "YMD")
replace SDP_one6 = 0 if Fecha >= date("20210201", "YMD") & Fecha <= date("20210531", "YMD")


*jun del 2021 a ago del 2022
replace SDP_one1 = SDP_one1 if Fecha >= date("20210601", "YMD") & Fecha <= date("20220731", "YMD")
replace SDP_one2 = SDP_IMG_V_jun212 if Fecha >= date("20210601", "YMD") & Fecha <= date("20220731", "YMD")
replace SDP_one3 = 0 if Fecha >= date("20210601", "YMD") & Fecha <= date("20220731", "YMD")
replace SDP_one4 = 0 if Fecha >= date("20210601", "YMD") & Fecha <= date("20220731", "YMD")
replace SDP_one5 = 0 if Fecha >= date("20210601", "YMD") & Fecha <= date("202200731", "YMD")
replace SDP_one6 = 0 if Fecha >= date("20210601", "YMD") & Fecha <= date("202200731", "YMD")

drop SDP_IMG SDP_IS
gen SDP_IMG = SDP_one1 + SDP_one2 + SDP_one3 + SDP_one4 + SDP_one5 + SDP_one6
gen SDP_IS = SDP_IngSol1 + SDP_IngSol2 + SDP_IngSol3 + SDP_IngSol4 + SDP_IngSol5 + SDP_IngSol6

****
*Restricciones a la movilidad 


gen res_mov = 0

replace res_mov = 1 if Fecha >= date("20200320", "YMD") & Fecha <= date("20200426", "YMD")

replace res_mov = 2 if Fecha >= date("20200427", "YMD") & Fecha <= date("20200830", "YMD")

replace res_mov = 2 if Fecha >= date("20210115", "YMD") & Fecha <= date("20210118", "YMD")

replace res_mov = 2 if Fecha >= date("20210410", "YMD") & Fecha <= date("20210413", "YMD")

replace res_mov = 3 if Fecha >= date("20200509", "YMD") & Fecha <= date("202005023", "YMD") & (COD_UPZ == "UPZ113" | COD_UPZ == "UPZ79" | COD_UPZ == "UPZ82" | COD_UPZ == "UPZ80")

replace res_mov = 3 if Fecha >= date("20200515", "YMD") & Fecha <= date("20200531", "YMD") & (COD_UPZ == "UPZ90" | COD_UPZ == "UPZ111" | COD_UPZ == "UPZ18" | COD_UPZ == "UPZ39" | COD_UPZ == "UPZ84")

replace res_mov = 3 if Fecha >= date("20200601", "YMD") & Fecha <= date("20200614", "YMD") & (NMB_LC_CM == "KENNEDY")

replace res_mov = 3 if Fecha >= date("20210105", "YMD") & Fecha <= date("20210117", "YMD") & (NMB_LC_CM == "SUBA" | NMB_LC_CM == "ENGATIVA" | NMB_LC_CM == "USAQUEN" | NMB_LC_CM == "TEUSAQUILLO" )
 

* numero de transacciones por año mes semana upz && año upz && upz && total (esto para la estrategía para rellenar vacios)
foreach i in IS_one IMG_one CM_one JA_one IVA_one FA_one one IS_one_M IMG_one_M CM_one_M JA_one_M IVA_one_M FA_one_M one_M IS_Monto IMG_Monto CM_Monto JA_Monto IVA_Monto FA_Monto Monto IS_Monto_M IMG_Monto_M CM_Monto_M JA_Monto_M IVA_Monto_M FA_Monto_M Monto_M  {
    egen sumYMWU_`i' = total(`i'), by(year month week UPZ)	
    egen sumYMU_`i' = total(`i'), by(year month UPZ)
    egen sumYU_`i' = total(`i'), by(year UPZ)
	egen sumU_`i' = total(`i'), by(UPZ)
	egen sum_`i' = total(`i')
	
	gen part_week_`i' = sumYMWU_`i' / sumYMU_`i'
	gen part_week1_`i' = sumYMWU_`i' / sumYMU_`i' if week ==1
	gen part_week2_`i' = sumYMWU_`i' / sumYMU_`i' if week ==2
	gen part_week3_`i' = sumYMWU_`i' / sumYMU_`i' if week ==3
	gen part_week4_`i' = sumYMWU_`i' / sumYMU_`i' if week ==4

	bys year month UPZ: egen mean_part_week1_`i' = mean(part_week1_`i')
	replace part_week1_`i' = mean_part_week1_`i' if missing(part_week1_`i')
	drop mean_part_week1_`i'

	bys year month UPZ: egen mean_part_week2_`i' = mean(part_week2_`i')
	replace part_week2_`i' = mean_part_week2_`i' if missing(part_week2_`i')
	drop mean_part_week2_`i'

	bys year month UPZ: egen mean_part_week3_`i' = mean(part_week3_`i')
	replace part_week3_`i' = mean_part_week3_`i' if missing(part_week3_`i')
	drop mean_part_week3_`i'
	
	bys year month UPZ: egen mean_part_week4_`i' = mean(part_week4_`i')
	replace part_week4_`i' = mean_part_week4_`i' if missing(part_week4_`i')
	drop mean_part_week4_`i'
	
	recode part_week_`i' part_week1_`i' part_week2_`i' part_week3_`i' part_week4_`i' (mis = 0)
	}

* numero de transacciones a mujeres
foreach var in one IS_one IMG_one CM_one JA_one IVA_one FA_one Monto IS_Monto IMG_Monto CM_Monto JA_Monto IVA_Monto FA_Monto{
	gen Per_muj_`var' = sumYMU_`var'_M / sumYMU_`var'
	replace Per_muj_`var' = sumYU_`var'_M / sumYU_`var' if Per_muj_`var' == . 
	replace Per_muj_`var' = sumU_`var'_M / sumU_`var' if Per_muj_`var' == . 
	replace Per_muj_`var' = sum_`var'_M / sum_`var' if Per_muj_`var' == . 
}

*Se eliminan las variables creadas hace dos loops
foreach i in IS_one IMG_one CM_one JA_one IVA_one FA_one one IS_one_M IMG_one_M CM_one_M JA_one_M IVA_one_M FA_one_M one_M IS_Monto IMG_Monto CM_Monto JA_Monto IVA_Monto FA_Monto Monto IS_Monto_M IMG_Monto_M CM_Monto_M JA_Monto_M IVA_Monto_M FA_Monto_M Monto_M  {
    drop sumYMWU_`i' - sum_`i'
}

* se crean las categorías de programa - transaccion que no existieron (esto para que los loosp se puedan calcular sin hacer cambios importantes)

gen FA_one_2 = 0
gen FA_one_2_M = 0 
gen FA_one_2_H = 0 

gen IS_one_1 = 0
gen IS_one_1_M = 0 
gen IS_one_1_H = 0 
 
gen IS_one_2 = 0 
gen IS_one_2_M = 0 
gen IS_one_2_H = 0 

gen FA_Monto_2 = 0
gen FA_Monto_2_M = 0
gen FA_Monto_2_H = 0

gen IS_Monto_1 = 0
gen IS_Monto_1_M = 0 
gen IS_Monto_1_H = 0 

gen IS_Monto_2 = 0
gen IS_Monto_2_M = 0 
gen IS_Monto_2_H = 0 

* Calculo de monto por ... 
gen Monto_per_HBM = Monto / SDP_IMG // Beneficiario en IMG
gen Monto_per_H = Monto / TP16_HOG // Hogar en IMG
gen Monto_per_tx = Monto / one // transacción
recode Monto_per_tx (mis = 0)

*numero de transacciones en el mes & proporción de transacciones del mes en el día 
egen sum_mes_one = total(one), by(UPZ year month)
gen pr_dia_one = one / sum_mes_one
recode pr_dia_one (mis = 0) //realización efectiva por mes

graph bar (mean) pr_dia_one, over(day)

*potencial numero de transaccioens en al día
gen Pot_UPZMES_one = (SDP_CM + SDP_FA + SDP_IS + SDP_IVA + SDP_JA ) + SDP_IMG

gen Pot_UPZDIA_one = pr_dia_one * Pot_UPZMES_one // supuesto fuerte: de mantenerse las proporciones de transaccioens como sería la cantidad potencial de transacciones

gen tx_efect_dia_one = one / Pot_UPZDIA_one
recode tx_efect_dia_one (mis = 0)

gen one_1 = CM_one_1 + JA_one_1 + FA_one_1 + IVA_one_1 + IS_one_1 + IMG_one_1
gen one_2 = CM_one_2 + JA_one_2 + FA_one_2 + IVA_one_2 + IS_one_2 + IMG_one_2
gen one_3 = CM_one_3 + JA_one_3 + FA_one_3 + IVA_one_3 + IS_one_3 + IMG_one_3
gen one_4 = CM_one_4 + JA_one_4 + FA_one_4 + IVA_one_4 + IS_one_4 + IMG_one_4
gen one_5 = CM_one_5 + JA_one_5 + FA_one_5 + IVA_one_5 + IS_one_5 + IMG_one_5 

gen one_1_M = CM_one_1_M + JA_one_1_M + FA_one_1_M + IVA_one_1_M + IS_one_1_M + IMG_one_1_M
gen one_2_M = CM_one_2_M + JA_one_2_M + FA_one_2_M + IVA_one_2_M + IS_one_2_M + IMG_one_2_M
gen one_3_M = CM_one_3_M + JA_one_3_M + FA_one_3_M + IVA_one_3_M + IS_one_3_M + IMG_one_3_M
gen one_4_M = CM_one_4_M + JA_one_4_M + FA_one_4_M + IVA_one_4_M + IS_one_4_M + IMG_one_4_M
gen one_5_M = CM_one_5_M + JA_one_5_M + FA_one_5_M + IVA_one_5_M + IS_one_5_M + IMG_one_5_M 

gen one_1_H = CM_one_1_H + JA_one_1_H + FA_one_1_H + IVA_one_1_H + IS_one_1_H + IMG_one_1_H
gen one_2_H = CM_one_2_H + JA_one_2_H + FA_one_2_H + IVA_one_2_H + IS_one_2_H + IMG_one_2_H
gen one_3_H = CM_one_3_H + JA_one_3_H + FA_one_3_H + IVA_one_3_H + IS_one_3_H + IMG_one_3_H
gen one_4_H = CM_one_4_H + JA_one_4_H + FA_one_4_H + IVA_one_4_H + IS_one_4_H + IMG_one_4_H
gen one_5_H = CM_one_5_H + JA_one_5_H + FA_one_5_H + IVA_one_5_H + IS_one_5_H + IMG_one_5_H 


gen Monto_1 = CM_Monto_1 + JA_Monto_1 + FA_Monto_1 + IVA_Monto_1 + IS_Monto_1 + IMG_Monto_1
gen Monto_2 = CM_Monto_2 + JA_Monto_2 + FA_Monto_2 + IVA_Monto_2 + IS_Monto_2 + IMG_Monto_2
gen Monto_3 = CM_Monto_3 + JA_Monto_3 + FA_Monto_3 + IVA_Monto_3 + IS_Monto_3 + IMG_Monto_3
gen Monto_4 = CM_Monto_4 + JA_Monto_4 + FA_Monto_4 + IVA_Monto_4 + IS_Monto_4 + IMG_Monto_4
gen Monto_5 = CM_Monto_5 + JA_Monto_5 + FA_Monto_5 + IVA_Monto_5 + IS_Monto_5 + IMG_Monto_5 

gen Monto_1_M = CM_Monto_1_M + JA_Monto_1_M + FA_Monto_1_M + IVA_Monto_1_M + IS_Monto_1_M + IMG_Monto_1_M
gen Monto_2_M = CM_Monto_2_M + JA_Monto_2_M + FA_Monto_2_M + IVA_Monto_2_M + IS_Monto_2_M + IMG_Monto_2_M
gen Monto_3_M = CM_Monto_3_M + JA_Monto_3_M + FA_Monto_3_M + IVA_Monto_3_M + IS_Monto_3_M + IMG_Monto_3_M
gen Monto_4_M = CM_Monto_4_M + JA_Monto_4_M + FA_Monto_4_M + IVA_Monto_4_M + IS_Monto_4_M + IMG_Monto_4_M
gen Monto_5_M = CM_Monto_5_M + JA_Monto_5_M + FA_Monto_5_M + IVA_Monto_5_M + IS_Monto_5_M + IMG_Monto_5_M 

gen Monto_1_H = CM_Monto_1_H + JA_Monto_1_H + FA_Monto_1_H + IVA_Monto_1_H + IS_Monto_1_H + IMG_Monto_1_H
gen Monto_2_H = CM_Monto_2_H + JA_Monto_2_H + FA_Monto_2_H + IVA_Monto_2_H + IS_Monto_2_H + IMG_Monto_2_H
gen Monto_3_H = CM_Monto_3_H + JA_Monto_3_H + FA_Monto_3_H + IVA_Monto_3_H + IS_Monto_3_H + IMG_Monto_3_H
gen Monto_4_H = CM_Monto_4_H + JA_Monto_4_H + FA_Monto_4_H + IVA_Monto_4_H + IS_Monto_4_H + IMG_Monto_4_H
gen Monto_5_H = CM_Monto_5_H + JA_Monto_5_H + FA_Monto_5_H + IVA_Monto_5_H + IS_Monto_5_H + IMG_Monto_5_H 


rename (SDP_one1 SDP_one2 SDP_one3 SDP_one4 SDP_one5 SDP_one6) (SDP_IMG1 SDP_IMG2 SDP_IMG3 SDP_IMG4 SDP_IMG5 SDP_IMG6)

foreach i in SDP_IMG SDP_famAcc SDP_jovAcc SDP_CM SDP_IngSol SDP_IVA{
	forvalues j = 1(1)6{
		rename `i'`j' `i'_`j'
	}
}  

forvalues j = 1(1)6{
		rename SDP_famAcc_`j' SDP_FA_`j'
		rename SDP_jovAcc_`j' SDP_JA_`j'
		rename SDP_IngSol_`j' SDP_IS_`j'
	}

foreach i in SDP_IMG SDP_FA SDP_JA SDP_CM SDP_IS SDP_IVA{
	replace `i'_5 = `i'_5 + `i'_6
}

drop SDP_IMG_6 SDP_FA_6 SDP_JA_6 SDP_CM_6 SDP_IS_6 SDP_IVA_6
	
* Esto no es más sino el calculo de las transacciones en cada mes
gen SDP_1 = (SDP_CM_1 + SDP_JA_1 + SDP_FA_1 + SDP_IVA_1 + SDP_IS_1) + SDP_IMG_1 
gen SDP_2 = (SDP_CM_2 + SDP_JA_2 + SDP_FA_2 + SDP_IVA_2 + SDP_IS_2) + SDP_IMG_2
gen SDP_3 = (SDP_CM_3 + SDP_JA_3 + SDP_FA_3 + SDP_IVA_3 + SDP_IS_3) + SDP_IMG_3
gen SDP_4 = (SDP_CM_4 + SDP_JA_4 + SDP_FA_4 + SDP_IVA_4 + SDP_IS_4) + SDP_IMG_4
gen SDP_5 = (SDP_CM_5 + SDP_JA_5 + SDP_FA_5 + SDP_IVA_5 + SDP_IS_5) + SDP_IMG_5 


foreach i in CM JA FA IVA IS IMG{	
	forvalues j = 1(1)5{
		egen total_`i'_Monto_`j' = total(`i'_Monto_`j') if `i'_Monto_`j' != 0, by(year)
		egen total_`i'_one_`j' = total(`i'_one_`j') if `i'_Monto_`j' != 0, by(year)
		gen Mmean_`i'_`j' = total_`i'_Monto_`j' / total_`i'_one_`j'
		sum Mmean_`i'_`j'
		gen SDP_`i'_Monto_`j' = SDP_`i'_`j' * Mmean_`i'_`j'
		recode SDP_`i'_Monto_`j' (mis = 0)
		drop total_`i'_Monto_`j' total_`i'_one_`j' Mmean_`i'_`j'
	}
}


foreach i in CM JA FA IVA IS IMG{
	gen SDP_`i'_Monto = SDP_`i'_Monto_1 + SDP_`i'_Monto_2 +  SDP_`i'_Monto_3 + SDP_`i'_Monto_4 +  SDP_`i'_Monto_5
}

gen Pot_UPZMES_Monto = ((SDP_CM_Monto + SDP_FA_Monto + SDP_IS_Monto + SDP_IVA_Monto + SDP_JA_Monto )) + SDP_IMG_Monto
gen Pot_UPZDIA_Monto = pr_dia_one * Pot_UPZMES_Monto

gen SDP_Monto_1 = (SDP_CM_Monto_1 + SDP_JA_Monto_1 + SDP_FA_Monto_1 + SDP_IVA_Monto_1 + SDP_IS_Monto_1) + SDP_IMG_Monto_1 
gen SDP_Monto_2 = (SDP_CM_Monto_2 + SDP_JA_Monto_2 + SDP_FA_Monto_2 + SDP_IVA_Monto_2 + SDP_IS_Monto_2) + SDP_IMG_Monto_2
gen SDP_Monto_3 = (SDP_CM_Monto_3 + SDP_JA_Monto_3 + SDP_FA_Monto_3 + SDP_IVA_Monto_3 + SDP_IS_Monto_3) + SDP_IMG_Monto_3
gen SDP_Monto_4 = (SDP_CM_Monto_4 + SDP_JA_Monto_4 + SDP_FA_Monto_4 + SDP_IVA_Monto_4 + SDP_IS_Monto_4) + SDP_IMG_Monto_4
gen SDP_Monto_5 = (SDP_CM_Monto_5 + SDP_JA_Monto_5 + SDP_FA_Monto_5 + SDP_IVA_Monto_5 + SDP_IS_Monto_5) + SDP_IMG_Monto_5


foreach i in CM_one JA_one FA_one IVA_one IS_one IMG_one one SDP_CM SDP_FA SDP_IS SDP_IVA SDP_JA SDP_IMG SDP CM_Monto JA_Monto FA_Monto IVA_Monto IS_Monto IMG_Monto Monto SDP_CM_Monto SDP_JA_Monto SDP_FA_Monto SDP_IVA_Monto SDP_IS_Monto SDP_IMG_Monto SDP_Monto {
	recode `i'_1 `i'_2 `i'_3 `i'_4 (mis = 0)
	gen `i'_Pobre = `i'_1 + `i'_3
	gen `i'_Vulne = `i'_2 + `i'_4
}

foreach i in CM_one JA_one FA_one IVA_one IS_one IMG_one one CM_Monto JA_Monto FA_Monto IVA_Monto IS_Monto IMG_Monto Monto {
	
	recode `i'_1_H `i'_1_M `i'_2_H `i'_2_M `i'_3_H `i'_3_M `i'_4_H `i'_4_M `i'_5_H `i'_5_M (mis = 0)
	
	gen `i'_M_Pobre = `i'_1 + `i'_3
	gen `i'_H_Pobre = `i'_1 + `i'_3
	gen `i'_M_Vulne = `i'_2 + `i'_4
	gen `i'_H_Vulne = `i'_2 + `i'_4
}

sort UPZ year month 
foreach i in IMG_one CM_one JA_one FA_one IVA_one IS_one IMG_one_1 IMG_one_2 IMG_one_3 IMG_one_4 IMG_one_5 CM_one_1 CM_one_2 CM_one_3 CM_one_4 CM_one_5 JA_one_1 JA_one_2 JA_one_3 JA_one_4 JA_one_5 FA_one_1 FA_one_2 FA_one_3 FA_one_4 FA_one_5 IVA_one_1 IVA_one_2 IVA_one_3 IVA_one_4 IVA_one_5 IS_one_1 IS_one_2 IS_one_3 IS_one_4 IS_one_5 CM_one_Pobre JA_one_Pobre FA_one_Pobre IVA_one_Pobre IS_one_Pobre IMG_one_Pobre CM_one_Vulne JA_one_Vulne FA_one_Vulne IVA_one_Vulne IS_one_Vulne IMG_one_Vulne {
	egen sum_mes_`i' = total(`i'), by(UPZ year month)
	gen pr_dia_`i' = `i' / sum_mes_`i'
	recode pr_dia_`i' (mis = 0)
	drop sum_mes_`i' 
}


foreach i in CM FA IMG IS IVA JA{
	foreach j in "" _1 _2 _3 _4 _5 _Pobre _Vulne{
		gen Pot_dia_`i'`j' = SDP_`i'`j' * pr_dia_`i'_one`j'
		gen Pot_mt_dia_`i'`j' = SDP_`i'_Monto`j' * pr_dia_`i'_one`j'		
		gen tx_efect_dia_`i'`j' = `i'_one`j' / Pot_dia_`i'`j'
		recode Pot_dia_`i'`j' Pot_mt_dia_`i'`j' tx_efect_dia_`i'`j' (mis = 0)
		*dis "Pot_dia_`i'_`j'"
		*dis "SDP_`i'"
		*dis "pr_dia_`i'_`j'"
	}
}


sum pr_dia_one if one != . & one != 0 & Fecha >= date("20200301", "YMD") 

sum pr_dia_one pr_dia_IMG_one pr_dia_CM_one pr_dia_JA_one pr_dia_FA_one pr_dia_IVA_one pr_dia_IS_one if Fecha >= date("20200301", "YMD") 

*se define un día de altas transacciones si el porcentaje de transacciones es superior a la media 
foreach i in pr_dia_one pr_dia_IMG_one pr_dia_CM_one pr_dia_JA_one pr_dia_FA_one pr_dia_IVA_one pr_dia_IS_one{
	sum Fecha if `i' != . & `i' != 0
	local min_Fecha = r(min)
	local max_Fecha = r(max)
	
	egen mean_pr_dia_`i' = mean(`i') if Fecha >= `min_Fecha' & Fecha <= `max_Fecha' & `i' != . & `i' != 0
    egen sd_pr_dia_`i' = sd(`i') if Fecha >= `min_Fecha' & Fecha <= `max_Fecha' & `i' != . & `i' != 0

	gen Acum_`i' = .
	replace Acum_`i' = 1 if `i' > mean_pr_dia_`i' & `i' !=. 
	replace Acum_`i' = 0 if Acum_`i' ==. & Fecha >= `min_Fecha' & Fecha <= `max_Fecha'
    
	gen Acum_std_`i' = .
    replace Acum_std_`i' = 1 if `i' > (mean_pr_dia_`i' + 2*sd_pr_dia_`i') & `i' !=.
    replace Acum_std_`i' = 0 if Acum_std_`i' ==. & Fecha >= `min_Fecha' & Fecha <= `max_Fecha'
}

drop mean_pr_dia_pr_dia_one mean_pr_dia_pr_dia_IMG_one mean_pr_dia_pr_dia_CM_one mean_pr_dia_pr_dia_JA_one mean_pr_dia_pr_dia_FA_one mean_pr_dia_pr_dia_IVA_one mean_pr_dia_pr_dia_IS_one sd_pr_dia_pr_dia_one sd_pr_dia_pr_dia_IMG_one sd_pr_dia_pr_dia_CM_one sd_pr_dia_pr_dia_JA_one sd_pr_dia_pr_dia_FA_one sd_pr_dia_pr_dia_IVA_one sd_pr_dia_pr_dia_IS_one

gen mark_gap = 0 if Acum_pr_dia_one == 1
gen mark_gap_v2 = 0 if Acum_std_pr_dia_one == 1

sort UPZ Fecha
by UPZ: replace mark_gap = mark_gap[_n-1] +1 if missing(mark_gap)
by UPZ: replace mark_gap_v2 = mark_gap_v2[_n-1] +1 if missing(mark_gap_v2)

replace mark_gap  = 30 if mark_gap == . 
replace mark_gap_v2  = 30 if mark_gap_v2 == . 


recode one IMG_one CM_one JA_one FA_one IVA_one IS_one (0 = .)

scatter one day, xtitle("Día") ytitle("Transacciones SS")
graph export "RUTA_LOCAL/Tesis/Data/Export/scatter_SS.png", replace

scatter IMG_one day, xtitle("Día") ytitle("Transacciones IMG")
graph export "RUTA_LOCAL/Tesis/Data/Export/scatter_IMG.png", replace

scatter CM_one day, xtitle("Día") ytitle("Transacciones Colombia Mayor")
graph export "RUTA_LOCAL/Tesis/Data/Export/scatter_ColombiaMayor.png", replace

scatter JA_one day, xtitle("Día") ytitle("Transacciones Jóvenes en Acción")
graph export "RUTA_LOCAL/Tesis/Data/Export/scatter_JovenesAccion.png", replace

scatter FA_one day, xtitle("Día") ytitle("Transacciones Familias en Acciónn")
graph export "RUTA_LOCAL/Tesis/Data/Export/scatter_FamiliasAccion.png", replace

scatter IVA_one day, xtitle("Día") ytitle("Transacciones Devolución del IVA")
graph export "RUTA_LOCAL/Tesis/Data/Export/scatter_DevolucionIVA.png", replace

scatter IS_one day, xtitle("Día") ytitle("Transacciones Ingreso Solidario")
graph export "RUTA_LOCAL/Tesis/Data/Export/scatter_IngresoSolidario.png", replace


// Transacciones SS
scatter one day if year == 2019, mcolor("yellow%20") legend(label(1 "2019")) || ///
scatter one day if year == 2020, mcolor("blue%20") legend(label(2 "2020")) || ///
scatter one day if year == 2021, mcolor("red%20") legend(label(3 "2021")) || ///
scatter one day if year == 2022, mcolor("green%20") legend(label(4 "2022")) ///
xtitle("Día") ytitle("Transacciones SS")
graph export "RUTA_LOCAL/Tesis/Data/Export/scatter_SS2.png", replace

// Transacciones IMG
scatter IMG_one day if year == 2019, mcolor("yellow%20") legend(label(1 "2019")) || ///
scatter IMG_one day if year == 2020, mcolor("blue%20") legend(label(2 "2020")) || ///
scatter IMG_one day if year == 2021, mcolor("red%20") legend(label(3 "2021")) || ///
scatter IMG_one day if year == 2022, mcolor("green%20") legend(label(4 "2022")) ///
xtitle("Día") ytitle("Transacciones IMG")
graph export "RUTA_LOCAL/Tesis/Data/Export/scatter_IMG2.png", replace

// Transacciones Colombia Mayor
scatter CM_one day if year == 2019, mcolor("yellow%20") legend(label(1 "2019")) || ///
scatter CM_one day if year == 2020, mcolor("blue%20") legend(label(2 "2020")) || ///
scatter CM_one day if year == 2021, mcolor("red%20") legend(label(3 "2021")) || ///
scatter CM_one day if year == 2022, mcolor("green%20") legend(label(4 "2022")) ///
xtitle("Día") ytitle("Transacciones Colombia Mayor")
graph export "RUTA_LOCAL/Tesis/Data/Export/scatter_ColombiaMayor2.png", replace

// Transacciones Jóvenes en Acción
scatter JA_one day if year == 2019, mcolor("yellow%20") legend(label(1 "2019")) || ///
scatter JA_one day if year == 2020, mcolor("blue%20") legend(label(2 "2020")) || ///
scatter JA_one day if year == 2021, mcolor("red%20") legend(label(3 "2021")) || ///
scatter JA_one day if year == 2022, mcolor("green%20") legend(label(4 "2022")) ///
xtitle("Día") ytitle("Transacciones Jóvenes en Acción")
graph export "RUTA_LOCAL/Tesis/Data/Export/scatter_JovenesAccion2.png", replace

// Transacciones Familias en Acción
scatter FA_one day if year == 2019, mcolor("yellow%20") legend(label(1 "2019")) || ///
scatter FA_one day if year == 2020, mcolor("blue%20") legend(label(2 "2020")) || ///
scatter FA_one day if year == 2021, mcolor("red%20") legend(label(3 "2021")) || ///
scatter FA_one day if year == 2022, mcolor("green%20") legend(label(4 "2022")) ///
xtitle("Día") ytitle("Transacciones Familias en Acción")
graph export "RUTA_LOCAL/Tesis/Data/Export/scatter_FamiliasAccion2.png", replace

// Transacciones Devolución del IVA
scatter IVA_one day if year == 2019, mcolor("yellow%20") legend(label(1 "2019")) || /// 
scatter IVA_one day if year == 2020, mcolor("blue%20") legend(label(2 "2020")) || ///
scatter IVA_one day if year == 2021, mcolor("red%20") legend(label(3 "2021")) || ///
scatter IVA_one day if year == 2022, mcolor("green%20") legend(label(4 "2022")) ///
xtitle("Día") ytitle("Transacciones Devolución del IVA")
graph export "RUTA_LOCAL/Tesis/Data/Export/scatter_DevolucionIVA2.png", replace

// Transacciones Ingreso Solidario
scatter IS_one day if year == 2019, mcolor("yellow%20") legend(label(1 "2019")) || ///
scatter IS_one day if year == 2020, mcolor("blue%20") legend(label(2 "2020")) || ///
scatter IS_one day if year == 2021, mcolor("red%20") legend(label(3 "2021")) || ///
scatter IS_one day if year == 2022, mcolor("green%20") legend(label(4 "2022")) ///
xtitle("Día") ytitle("Transacciones Ingreso Solidario")
graph export "RUTA_LOCAL/Tesis/Data/Export/scatter_IngresoSolidario2.png", replace

recode one IMG_one CM_one JA_one FA_one IVA_one IS_one (mis = 0)

save "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg.dta", replace


**# Bookmark #1
use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg.dta", clear

merge m:1 COD_UPZ using "RUTA_LOCAL/Tesis/Data/Controles/UPZ_ipm.dta", gen(mrg_IPM)

drop if mrg_IPM == 2 
drop mrg_IPM

merge m:1 COD_UPZ using "RUTA_LOCAL/Tesis/Data/Controles/UPZ_L.dta", gen(mrg_L)
drop if mrg_L == 2 
drop mrg_L

merge m:1 COD_UPZ using "RUTA_LOCAL/Tesis/Data/Controles/Disimilitud_ipm.dta", gen(mrg_Dis)
drop if mrg_Dis == 2 
drop mrg_Dis

merge m:1 COD_UPZ using "RUTA_LOCAL/Tesis/Data/Controles/UPZ_dist.dta", gen(mrg_Dist)
drop if mrg_Dist == 2 
drop mrg_Dist

encode NMB_LC_CM, gen(loc_num)
gen YW=yw(year(Fecha), week(Fecha))
format YW %tw

format YM %tm         

merge m:1 COD_UPZ YW using "RUTA_LOCAL/Tesis/Data/Movilidad/Export/Movilidad_TM_UPZ.dta", gen(mrg_TM)
drop if mrg_TM == 2 

merge m:1 COD_UPZ YM using "RUTA_LOCAL/Tesis/Data/GEE/NightLights_UPZ_2020_2022_monthly.dta", gen(mrg_NL)
drop if mrg_NL == 2 

merge m:1 COD_UPZ YW using "RUTA_LOCAL/Tesis/Data/GEE/Precipitation_UPZ_20to22.dta", gen(mrg_ll)
drop if mrg_ll == 2 

save "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg2.dta", replace



**# Bookmark #2
use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg2.dta", clear


gen Monto_TMO = IMG_Monto + IVA_Monto + IS_Monto
gen one_TMO = IMG_one + IVA_one + IS_one
gen Monto_mujer = IMG_Monto_M + IS_Monto_M + IVA_Monto_M
gen Monto_hombre = IMG_Monto_H + IS_Monto_H + IVA_Monto_H


gen Monto_mujer_porc = Monto_mujer / Monto_TMO

// promedio de Monto_mujer_porc a nivel de MY y COD_UPZ
bysort YM COD_UPZ: egen promedio_Monto_mujer_porc = mean(Monto_mujer_porc)
replace Monto_mujer_porc = promedio_Monto_mujer_porc if Monto_TMO == 0
bysort YM: egen promedio2_Monto_mujer_porc = mean(Monto_mujer_porc)
replace Monto_mujer_porc = promedio2_Monto_mujer_porc if Monto_TMO == 0 & Monto_mujer_porc ==. 
drop promedio_Monto_mujer_porc promedio2_Monto_mujer_porc

* Proporción de Monto del día de la semana, sobre los montos de la semana
* Paso 1: Crear una suma semanal del Monto_TMO por cada UPZ y semana
bysort UPZ YW: egen total_semana = total(Monto_TMO)
* Paso 2: Calcular la proporción de cada día de la semana respecto al total de la semana
gen proporcion_diaS = Monto_TMO / total_semana
gen proporcion_lunes = (week_d == 1) * (Monto_TMO / total_semana)
gen proporcion_martes = (week_d == 2) * (Monto_TMO / total_semana)
gen proporcion_miercoles = (week_d == 3) * (Monto_TMO / total_semana)
gen proporcion_jueves = (week_d == 4) * (Monto_TMO / total_semana)
gen proporcion_viernes = (week_d == 5) * (Monto_TMO / total_semana)
gen proporcion_sabado = (week_d == 6) * (Monto_TMO / total_semana)
gen proporcion_domingo = (week_d == 0) * (Monto_TMO / total_semana)

* Proporción de Monto de la semana, sobre los montos del mes
* Paso 1: Crear una suma mensual del Monto_TMO por cada UPZ y mes
bysort UPZ year month: egen total_mes = total(Monto_TMO)
* Paso 2: Calcular la proporción de cada semana respecto al total mensual
gen proporcion_semM = Monto_TMO / total_mes

// Calcular Monto_TMO_Pob y su porcentaje
gen Monto_TMO_Pob = IVA_Monto_Pobre + IS_Monto_Pobre + IMG_Monto_Pobre
gen Monto_TMO_Pob_porc = Monto_TMO_Pob / Monto_TMO

// Calcular Monto_TMO_Vul y su porcentaje
gen Monto_TMO_Vul = IVA_Monto_Vulne + IS_Monto_Vulne + IMG_Monto_Vulne
gen Monto_TMO_Vul_porc = Monto_TMO_Vul / Monto_TMO

// Promedio de Monto_TMO_Pob_porc a nivel de YM y COD_UPZ
bysort YM COD_UPZ: egen promedio_Monto_TMO_Pob_porc = mean(Monto_TMO_Pob_porc)
replace Monto_TMO_Pob_porc = promedio_Monto_TMO_Pob_porc if Monto_TMO == 0

bysort YM: egen promedio2_Monto_TMO_Pob_porc = mean(Monto_TMO_Pob_porc)
replace Monto_TMO_Pob_porc = promedio2_Monto_TMO_Pob_porc if Monto_TMO == 0 & Monto_TMO_Pob_porc == .

// Promedio de Monto_TMO_Vul_porc a nivel de YM y COD_UPZ
bysort YM COD_UPZ: egen promedio_Monto_TMO_Vul_porc = mean(Monto_TMO_Vul_porc)
replace Monto_TMO_Vul_porc = promedio_Monto_TMO_Vul_porc if Monto_TMO == 0

bysort YM: egen promedio2_Monto_TMO_Vul_porc = mean(Monto_TMO_Vul_porc)
replace Monto_TMO_Vul_porc = promedio2_Monto_TMO_Vul_porc if Monto_TMO == 0 & Monto_TMO_Vul_porc == .

// Eliminar variables temporales
drop promedio_Monto_TMO_Pob_porc promedio2_Monto_TMO_Pob_porc
drop promedio_Monto_TMO_Vul_porc promedio2_Monto_TMO_Vul_porc

recode proporcion_diaS proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_domingo (mis = 0)


collapse (sum) DPro_nh_total DVio_nh_total DHog_nh_total DHog_nh_fem_p DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p DProPond_nh_total_p DVioPond_nh_total_p DAllPond_nh_total_p Monto Monto_Pobre Monto_Vulne IMG_Monto CM_Monto JA_Monto FA_Monto IVA_Monto IS_Monto IMG_Monto_Pobre IMG_Monto_Vulne Monto_1 Monto_2 Monto_3 Monto_4 Monto_5 Monto_TMO one_TMO proporcion_diaS proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_domingo proporcion_semM Monto_mujer Monto_TMO_Pob Monto_TMO_Vul Monto_hombre (mean) SDP_IMG indice_dis hogares_ipm L_km2 Dist_Park ATM_DIST Banc_DIST CAIs_DIST TP27_PERSO Precipi Nlights weighted_validations Monto_TMO_Pob_porc Monto_TMO_Vul_porc Monto_mujer_porc TP16_HOG SDP_1 SDP_2 SDP_3 SDP_4 SDP_5 (first) res_mov week month YM , by(year YW loc_num COD_UPZ)


encode COD_UPZ, gen(COD_UPZ_num)
xtset COD_UPZ_num YW

gen Monto_perc = Monto / TP27_PERSO
gen MontoTMO_perc = Monto_TMO / TP27_PERSO
gen MontoTMO2_perc = Monto_TMO / SDP_IMG
gen MontoTMO3_perc = Monto_TMO / hogares_ipm


gen OneTMO_perc = one_TMO / TP27_PERSO

gen MontoIMG_perc = IMG_Monto / TP27_PERSO
gen MontoPIMG_perc = IMG_Monto_Pobre / TP27_PERSO
gen MontoP_perc = Monto_TMO_Pob / TP27_PERSO
gen MontoV_perc = Monto_TMO_Vul / TP27_PERSO
gen MontoM_perc = Monto_mujer / TP27_PERSO
gen MontoH_perc = Monto_hombre / TP27_PERSO

gen FA_Monto_perc = FA_Monto / TP27_PERSO
gen JA_Monto_perc = JA_Monto / TP27_PERSO
gen CM_Monto_perc = CM_Monto / TP27_PERSO


global xb1 "indice_dis hogares_ipm L_km2 Dist_Park ATM_DIST Banc_DIST CAIs_DIST i.res_mov"
global xb2 "i.Localidad year#month "

gen ln_Monto = ln(Monto+1)
gen ln_MontoP = ln(Monto_Pobre+1)
gen ln_MontoV = ln(Monto_Vulne+1)

gen ln_DPro_nh_total = ln(DPro_nh_total + 1 )
gen ln_DVio_nh_total = ln(DVio_nh_total + 1 )
gen ln_DHog_nh_total = ln(DHog_nh_total + 1 )

gen Monto_Pperc = Monto_Pobre / TP27_PERSO

gen Periodo = .

replace Periodo = 1 if inrange(YM, ym(2020, 3), ym(2020, 9))
replace Periodo = 2 if inrange(YM, ym(2020, 10), ym(2021, 3))
replace Periodo = 3 if inrange(YM, ym(2021, 4), ym(2021, 6))
replace Periodo = 4 if inrange(YM, ym(2021, 7), ym(2022, 2))
replace Periodo = 5 if inrange(YM, ym(2022, 3), ym(2023, 6))
replace Periodo = 99 if YM < ym(2020, 3)


gen MontoTMO2_perc_F1 = F1.MontoTMO2_perc
gen MontoTMO2_perc_F2 = F2.MontoTMO2_perc

gen MontoTMO_perc_F1 = F1.MontoTMO_perc
gen MontoTMO_perc_F2 = F2.MontoTMO_perc

gen Monto_perc_F1 = F1.Monto_perc
gen Monto_perc_F2 = F2.Monto_perc



sum MontoTMO_perc if MontoTMO_perc > 0, d
sum OneTMO_perc if OneTMO_perc > 0, d

gen tx_Monto = . 
replace tx_Monto = 1 if MontoTMO_perc >= 8848
replace tx_Monto = 0 if tx_Monto == .

gen tx_one = 0
replace tx_one = 1 if OneTMO_perc >= .0603926
replace tx_one = 0 if tx_one == .

gen TM_p = weighted_validations / TP27_PERSO





recode MontoTMO2_perc (mis = 0)

replace MontoTMO_perc = MontoTMO_perc / 1000
replace MontoTMO2_perc = MontoTMO2_perc / 1000
replace MontoTMO3_perc = MontoTMO3_perc / 1000
replace MontoM_perc = MontoM_perc / 1000
replace MontoH_perc = MontoH_perc / 1000
replace MontoV_perc = MontoV_perc / 1000
replace MontoP_perc = MontoP_perc / 1000
replace CM_Monto_perc = CM_Monto_perc / 1000
replace JA_Monto_perc = JA_Monto_perc / 1000
replace FA_Monto_perc = FA_Monto_perc / 1000

* Regresion con controles

save "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg3.dta", replace

use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg3.dta", replace

cd "RUTA_LOCAL/Tesis/"

keep if Periodo <= 2
keep if TP27_PERSO >= 10000


preserve

estpost sum DPro_nh_total_p DHog_nh_total_p DVio_nh_total_p MontoTMO_perc MontoM_perc MontoV_perc MontoP_perc proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p 

esttab using "Export\resumen.tex", cells("mean sd min max") replace ///
   title("Resumen de Estadísticas Descriptivas") ///
   label noobs alignment(D{.}{,}) collabels(none) nonotes tex

xtset   
xtdescribe

restore

*regresiones definitivas
*Delitos a la propiedad
**# Bookmark #1


* DProPond_nh_total_p

xtevent DProPond_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM  if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)
outreg2 using "Export\RegsDPond\Dpro.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDPond\Dpro_C0.png", as(png) replace // 

xtevent DProPond_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8)  norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)
outreg2 using "Export\RegsDPond\Dpro.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDPond\Dpro_CL.png", as(png) replace // 

xtevent DProPond_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first  
outreg2 using "Export\RegsDPond\Dpro.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsDPond\Dpro_CIV_proxy.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsDPond\Dpro_CIV.png", as(png) replace // 



* (pendiente) Exportar la primera etapa del tercer modelo 
/*
xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM COD_UPZ_num#c.YW if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
*/
sum MontoTMO_perc if Periodo <= 1


* Delitos Violentos


xtevent DVioPond_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg reghdfe nocons addabsorb(COD_UPZ_num)
outreg2 using "Export\RegsDPond\DVio.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDPond\DVio_C0.png", as(png) replace // 

xtevent DVioPond_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8)  norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 

outreg2 using "Export\RegsDPond\DVio.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDPond\DVio_CL.png", as(png) replace // 

xtevent DVioPond_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsDPond\DVio.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsDPond\DVio_CIV_proxy.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsDPond\DVio_CIV.png", as(png) replace // 





* Delitos agregados

xtevent DAllPond_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsDPond\DAll.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDPond\DAll_C0.png", as(png) replace // 

xtevent DAllPond_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsDPond\DAll.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDPond\DAll_CL.png", as(png) replace // 

xtevent DAllPond_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsDPond\DAll.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsDPond\DAll_CIV_proxy.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsDPond\DAll_CIV.png", as(png) replace // 




* Sólo con Tx a Pobres


xtevent DProPond_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoV_perc if (Periodo <= 2), pol(MontoP_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsDPond\Dpro_Pob.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDPond\Dpro_C0_Pob.png", as(png) replace // 

xtevent DProPond_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoV_perc if (Periodo <= 2), pol(MontoP_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsDPond\Dpro_Pob.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDPond\Dpro_CL_Pob.png", as(png) replace // 

xtevent DProPond_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoV_perc if (Periodo <= 2), pol(MontoP_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsDPond\Dpro_Pob.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsDPond\Dpro_CIV_proxy_Pob.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsDPond\Dpro_CIV_Pob.png", as(png) replace // 


* (pendiente) Exportar la primera etapa del tercer modelo 
/*
xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM COD_UPZ_num#c.YW if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
*/
sum MontoTMO_perc if Periodo <= 1




* Sólo con Tx a Vulnerables


xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoP_perc if (Periodo <= 2), pol(MontoV_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsDVul\Dpro_Vul.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDVul\Dpro_C0_Vul.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoP_perc if (Periodo <= 2), pol(MontoV_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsDVul\Dpro_Vul.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDVul\Dpro_CL_Vul.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoP_perc if (Periodo <= 2), pol(MontoV_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsDVul\Dpro_Vul.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsDVul\Dpro_CIV_proxy_Vul.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsDVul\Dpro_CIV_Vul.png", as(png) replace // 







* Sólo con Tx a Mujeres


xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsDMuj\Dpro_Muj.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDMuj\Dpro_C0_Muj.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsDMuj\Dpro_Muj.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDMuj\Dpro_CL_Muj.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsDMuj\Dpro_Muj.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsDMuj\Dpro_CIV_proxy_Muj.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsDMuj\Dpro_CIV_Muj.png", as(png) replace // 



*** Delitos Violentos 


xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsDMuj\DVio_Muj.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDMuj\DVio_C0_Muj.png", as(png) replace // 

xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsDMuj\DVio_Muj.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDMuj\DVio_CL_Muj.png", as(png) replace // 

xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsDMuj\DVio_Muj.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsDMuj\DVio_CIV_proxy_Muj.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsDMuj\DVio_CIV_Muj.png", as(png) replace // 





*** Violencia domestica 

* DHog_nh_fem_p
xtevent DHog_nh_fem_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsDMuj\DHog_Muj.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDMuj\DHog_C0_Muj.png", as(png) replace // 

xtevent DHog_nh_fem_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsDMuj\DHog_Muj.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsDMuj\DHog_CL_Muj.png", as(png) replace // 

xtevent DHog_nh_fem_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsDMuj\DHog_Muj.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsDMuj\DHog_CIV_proxy_Muj.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsDMuj\DHog_CIV_Muj.png", as(png) replace // 


use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg3.dta", replace

cd "RUTA_LOCAL/Tesis/"

keep if Periodo <= 2 

* Crear una nueva variable que contenga el percentil 75 de Monto_TMO por semana
egen p75_semanal = pctile(Monto_TMO), p(75) by(YW)

* Ahora puedes crear una variable que marque las observaciones donde Monto_TMO supera el percentil 75 en esa semana
gen marca_p75_semanal = Monto_TMO > p75_semanal

* Revisar las observaciones donde la marca es 1
list  COD_UPZ_num YW Monto_TMO p75_semanal marca_p75_semanal if marca_p75_semanal == 1


* Inicializar la variable de distancia con valores grandes para poder identificar las actualizaciones
gen distancia_p75 = .

* Asignar la distancia 0 para las semanas donde marca_p75_semanal == 1
replace distancia_p75 = 0 if marca_p75_semanal == 1

* Crear una variable temporal que indique si es la primera semana en la que ocurre el evento (marca_p75_semanal == 1)
gen evento_ocurrido = marca_p75_semanal

* Especificar el número máximo de semanas hacia atrás (ajusta este valor a tu preferencia)
local max_weeks 5

* Iterar sobre las semanas hacia atrás para calcular las distancias
forval i = 1/`max_weeks' {
    by COD_UPZ_num (YW): replace distancia_p75 = `i' if marca_p75_semanal[_n+`i'] == 1 & missing(distancia_p75)
}

* Limpiar la variable temporal
drop evento_ocurrido




bys distancia_p75: sum DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p 






use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg3.dta", clear

cd "RUTA_LOCAL/Tesis/"

keep if Periodo <= 2 
keep if TP27_PERSO >= 10000

* Crear una nueva variable que contenga el percentil 75 de Monto_TMO por semana
egen p75_semanal = pctile(Monto_TMO), p(75) by(YW)

* Ahora puedes crear una variable que marque las observaciones donde Monto_TMO supera el percentil 75 en esa semana
gen marca_p75_semanal = Monto_TMO > p75_semanal

* Revisar las observaciones donde la marca es 1
list  COD_UPZ_num YW Monto_TMO p75_semanal marca_p75_semanal if marca_p75_semanal == 1


* Inicializar la variable de distancia con valores grandes para poder identificar las actualizaciones
gen distancia_p75 = .

* Asignar la distancia 0 para las semanas donde marca_p75_semanal == 1
replace distancia_p75 = 0 if marca_p75_semanal == 1

* Especificar el número máximo de semanas hacia atrás y hacia adelante
local max_weeks 3

* Calcular las distancias hacia atrás
forval i = 1/`max_weeks' {
    by COD_UPZ_num (YW): replace distancia_p75 = `i' if marca_p75_semanal[_n+`i'] == 1 & missing(distancia_p75)
}

* Calcular las distancias hacia adelante (negativas)
forval i = 1/`max_weeks' {
    by COD_UPZ_num (YW): replace distancia_p75 = -`i' if marca_p75_semanal[_n-`i'] == 1 & missing(distancia_p75)
}

* Crear un boxplot de DPro_nh_total_p por categorías de distancia_p75 sin outliers y sin la nota
graph box DPro_nh_total_p, over(distancia_p75, label(labsize(small))) ///
    nooutsides note("") ///
    title("Delitos a la propiedad por distancia a la semana de pagos") ///
    ytitle("Tasa por cada 1.000 habitantes") ///
	

	* Crear un boxplot de DPro_nh_total_p por categorías de distancia_p75 sin outliers
graph box DVio_nh_total_p, over(distancia_p75, label(labsize(small))) ///
    nooutsides note("") ///
    title("Delitos Violentos por distancia a la semana de pagos") ///
    ytitle("Tasa por cada 1.000 habitantes")

	* Crear un boxplot de DPro_nh_total_p por categorías de distancia_p75 sin outliers
graph box DHog_nh_total_p, over(distancia_p75, label(labsize(small))) ///
    nooutsides note("") ///
    title("Violencia Domestica por distancia a la semana de pagos") ///
    ytitle("Tasa por cada 1.000 habitantes")

	
* Crear gráficos separados con colores y estilo personalizado

graph box DPro_nh_total_p, over(distancia_p75) horizontal title("Delitos a la propiedad") nooutsides note("")  ///
    ytitle(" ") ///
    graphregion(color(white)) box(1, lcolor(gray) lwidth(medium) color(blue*0.3))
graph save graph1.gph, replace

graph box DVio_nh_total_p, over(distancia_p75) horizontal title("Delitos Violentos") nooutsides note("")  ///
    ytitle("Tasas por cada 1.000 habitantes") ///
    graphregion(color(white)) box(1, lcolor(gray) lwidth(medium) color(red*0.3))
graph save graph2.gph, replace

graph box DHog_nh_total_p, over(distancia_p75) horizontal title("Violencia Doméstica") nooutsides note("")  ///
    ytitle(" ") ///
    graphregion(color(white)) box(1, lcolor(gray) lwidth(medium) color(green*0.3))
graph save graph3.gph, replace

* Combinar los gráficos en uno solo
graph combine graph1.gph graph2.gph graph3.gph, rows(1)
* Exportar el gráfico combinado en formato PNG (puedes cambiar el formato si lo deseas)
graph export "Data\Export\grafico_boxplot.png", as(png) replace



** NEU

use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg3.dta", clear

cd "RUTA_LOCAL/Tesis/"

* Filtros base
keep if Periodo <= 2 
keep if TP27_PERSO >= 10000

* Calcular el percentil 90 de Monto_TMO dentro de cada UPZ
egen p90_UPZ = pctile(Monto_TMO), p(75) by(COD_UPZ_num)

* Marcar las semanas con Monto_TMO superior al percentil 90 de su UPZ
gen marca_p90 = Monto_TMO > p90_UPZ

* Inicializar variable de distancia
gen distancia_p90 = .

* Asignar 0 a las semanas de alto monto
replace distancia_p90 = 0 if marca_p90 == 1

* Calcular distancias más cercanas hacia adelante y atrás (±1 a ±3)
forval i = 1/3 {
    gen aux_pos`i' = marca_p90[_n+`i']
    gen aux_neg`i' = marca_p90[_n-`i']
    
    replace distancia_p90 =  `i' if missing(distancia_p90) & aux_pos`i' == 1
    replace distancia_p90 = -`i' if missing(distancia_p90) & aux_neg`i' == 1
}

* Eliminar auxiliares
drop aux_pos* aux_neg*

* Graficar boxplots por distancia_p90

* Delitos a la propiedad
graph box DPro_nh_total_p, over(distancia_p90, label(labsize(small))) ///
    nooutsides note("") ///
    title("Delitos a la propiedad por distancia a semana de alto monto") ///
    ytitle("Tasa por cada 1.000 habitantes")

* Delitos violentos
graph box DVio_nh_total_p, over(distancia_p90, label(labsize(small))) ///
    nooutsides note("") ///
    title("Delitos Violentos por distancia a semana de alto monto") ///
    ytitle("Tasa por cada 1.000 habitantes")

* Violencia doméstica
graph box DHog_nh_total_p, over(distancia_p90, label(labsize(small))) ///
    nooutsides note("") ///
    title("Violencia Doméstica por distancia a semana de alto monto") ///
    ytitle("Tasa por cada 1.000 habitantes")

* Crear gráficos horizontales con estilo personalizado y guardar
graph box DPro_nh_total_p, over(distancia_p90) horizontal title("Delitos a la propiedad") nooutsides note("")  ///
    ytitle(" ") ///
    graphregion(color(white)) box(1, lcolor(gray) lwidth(medium) color(blue*0.3))
graph save graph1.gph, replace

graph box DVio_nh_total_p, over(distancia_p90) horizontal title("Delitos Violentos") nooutsides note("")  ///
    ytitle("Tasas por cada 1.000 habitantes") ///
    graphregion(color(white)) box(1, lcolor(gray) lwidth(medium) color(red*0.3))
graph save graph2.gph, replace

graph box DHog_nh_total_p, over(distancia_p90) horizontal title("Violencia Doméstica") nooutsides note("")  ///
    ytitle(" ") ///
    graphregion(color(white)) box(1, lcolor(gray) lwidth(medium) color(green*0.3))
graph save graph3.gph, replace

* Combinar y exportar
graph combine graph1.gph graph2.gph graph3.gph, rows(1)
graph export "Data\Export\grafico_boxplot.png", as(png) replace











*xteventtest, coefs(-8 -7 -6 -5 -4)

*Test that the sum of all pre-event coefficients is equal to 0
*xteventtest, allpre cumul

*Test whether the coefficients before the event follow a linear trend
*xteventtest, linpretrend

*Tests that the coefficients for the earliest 2 periods before the event are equal to 0
*xteventtest, overidpre(2)


*Delitos violentos

xtevent DPro_nh_total_p ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  Precipi Nlights weighted_validations i.COD_UPZ_num#c.YW  if (Periodo <= 2), pol(marca_p75_semanal) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

xteventplot, noprepval nopostpval  


*Delitos violentos

xtevent DVio_nh_total_p ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  Precipi Nlights weighted_validations i.COD_UPZ_num#c.YW  if (Periodo <= 2), pol(marca_p75_semanal) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

xteventplot, noprepval nopostpval  

xtevent DVio_nh_total_p ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  Precipi Nlights weighted_validations i.COD_UPZ_num#c.YW  if (Periodo <= 2), pol(marca_p75_semanal) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) proxy(weighted_validations )

* xteventplot, proxy 
xteventplot, overlay(iv) noprepval nopostpval  
xteventplot, noprepval nopostpval








* Predict

* xteventplot, proxy 
xteventplot, y
xteventplot, proxy 
xteventplot, overlay(iv) noprepval nopostpval  
xteventplot, noprepval nopostpval
xteventtest, constanteff
xteventtest, overidpost(8)

*Delitos a la propiedad


* xteventplot, proxy 
xteventplot, y
xteventplot, overlay(iv) noprepval nopostpval  
xteventplot, noprepval nopostpval


*never

*drop if COD_UPZ == "UPZ63"
*drop if COD_UPZ == "UPZ117"
*drop if COD_UPZ == "UPZ60"

