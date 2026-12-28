* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198


use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg3.dta", replace

cd "RUTA_LOCAL/Tesis/Data/regs_export_MMG"


*arreglo tiempo
egen id_semana = group(year month año_mes_semana)
xtset UPZ id_semana
sort UPZ id_semana 

* Consolidación PMO
gen Pot_p_PMO = Pot_dia_IMG_p + Pot_dia_IS_p + Pot_dia_IVA_p
gen one_p_PMO = IVA_one_p + IS_one_p + IMG_one_p

gen Pot_Pobp_PMO = Pot_dia_IMG_Pobre_p + Pot_dia_IS_Pobre_p + Pot_dia_IVA_Pobre_p 
gen Pot_Vulp_PMO = Pot_dia_IMG_Vulne_p + Pot_dia_IS_Vulne_p + Pot_dia_IVA_Vulne_p

gen one_Pobp_PMO = IVA_one_Pobre_p + IS_one_Pobre_p + IMG_one_Pobre_p
gen one_Vulp_PMO = IVA_one_Vulne_p + IS_one_Vulne_p + IMG_one_Vulne_p



*** Delitos a la propiedad ***

global xb1 "indice_dis hogares_ipm L_km2 Dist_Park ATM_DIST Banc_DIST CAIs_DIST i.res_mov"
global xb2 "i.Localidad year#month"


sum DPro_nh_total DVio_nh_total DHog_nh_total DHog_nh_fem Pot_p_PMO Pot_Pobp_PMO Pot_Vulp_PMO one_p_PMO one_p one_Vulne_p one_Pobre_p indice_dis hogares_ipm L_km2 Dist_Park ATM_DIST Banc_DIST CAIs_DIST  

***
*Tests


*ivreg2 ln_DPro_nh_total $xb1 $xb2  (Pot_Pobp_PMO Pot_Vulp_PMO = one_Pobp_PMO one_Vulp_PMO ), gmm2s cluster( año_mes_semana ) first savefirst endog(Pot_Pobp_PMO Pot_Vulp_PMO)  gmm2s




****20240810
gen ln_Monto = ln(Monto+1)
drop ln_DPro_nh_total_p
gen ln_DPro_nh_total_p = ln(DPro_nh_total_p + 1 )

xtevent DPro_nh_total_p indice_dis hogares_ipm L_km2 Dist_Park ATM_DIST Banc_DIST CAIs_DIST i.res_mov year#month PERSONAL, pol(one_Pobre) w(3) plot robust 
xtevent DVio_nh_total_p indice_dis hogares_ipm L_km2 Dist_Park ATM_DIST Banc_DIST CAIs_DIST i.res_mov year#month PERSONAL, pol(one_Pobre) w(3) plot robust trend(-2, method(gmm))
xtevent DHog_nh_total_p indice_dis hogares_ipm L_km2 Dist_Park ATM_DIST Banc_DIST CAIs_DIST i.res_mov year#month PERSONAL, pol(one_Pobre) w(3) plot robust 

*trend(-2, method(gmm))

gen one_txT = IMG_one + IS_one + IVA_one
gen ln_one_tx = ln(one_tx+1)

gen P2 = one_Pobre / PERSONAL


xteventplot, smpath(line)

**# Bookmark #4


***PMO: Sólo pagos de Programas de Transferencias Ordinarias
*FS
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_p_PMO = IMG_one_p IS_one_p IVA_one_p  ), gmm2s cluster( año_mes_semana ) first savefirst
est restore _ivreg2_Pot_p_PMO
outreg2 using "Modelo1_FS.tex", replace ctitle(IV FS) keep( IMG_one_p IS_one_p IVA_one_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex


*MCO
reg ln_DPro_nh_total Pot_p_PMO $xb1 $xb2 
outreg2 using "Modelo1.tex", replace ctitle(MCO Dpro) keep( Pot_p_PMO ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_p_PMO = IMG_one_p IS_one_p IVA_one_p  ), gmm2s cluster( año_mes_semana  ) 
outreg2 using "Modelo1.tex", append ctitle(IV Dpro) keep( Pot_p_PMO ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*PMO desagregado

ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_Pobp_PMO Pot_Vulp_PMO = IVA_one_Pobre_p  IS_one_Pobre_p  IMG_one_Pobre_p IVA_one_Vulne_p  IS_one_Vulne_p  IMG_one_Vulne_p), gmm2s cluster( año_mes_semana ) first savefirst 
*FS1
est restore _ivreg2_Pot_Pobp_PMO
outreg2 using "Model2_FS.tex", replace ctitle(MCO Dpro) keep(  IVA_one_Pobre_p  IS_one_Pobre_p  IMG_one_Pobre_p IVA_one_Vulne_p  IS_one_Vulne_p IMG_one_Vulne_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS2
est restore _ivreg2_Pot_Vulp_PMO
outreg2 using "Model2_FS.tex", append ctitle(MCO Dpro) keep(  IVA_one_Pobre_p  IS_one_Pobre_p  IMG_one_Pobre_p IVA_one_Vulne_p  IS_one_Vulne_p IMG_one_Vulne_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex

*MCO
reg ln_DPro_nh_total Pot_Pobp_PMO Pot_Vulp_PMO $xb1 $xb2 
outreg2 using "Moldel2.tex", replace ctitle(MCO Dpro) keep( Pot_Pobp_PMO Pot_Vulp_PMO ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex 

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_Pobp_PMO Pot_Vulp_PMO =  IVA_one_Pobre_p  IS_one_Pobre_p  IMG_one_Pobre_p IVA_one_Vulne_p  IS_one_Vulne_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana ) first savefirst 
outreg2 using "Moldel2.tex", append ctitle(IV Dpro) keep( Pot_Pobp_PMO Pot_Vulp_PMO) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 

*PMO por programa    
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p = IMG_one_p IS_one_p IVA_one_p ) , gmm2s cluster( año_mes_semana ) first savefirst 

*FS1
est restore _ivreg2_Pot_dia_IMG_p
outreg2 using "Model2b_FS.tex", replace ctitle(MCO Dpro) keep( IMG_one_p IS_one_p IVA_one_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS2
est restore _ivreg2_Pot_dia_IS_p
outreg2 using "Model2b_FS.tex", append ctitle(MCO Dpro) keep( IMG_one_p IS_one_p IVA_one_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS2
est restore _ivreg2_Pot_dia_IVA_p
outreg2 using "Model2b_FS.tex", append ctitle(MCO Dpro) keep( IMG_one_p IS_one_p IVA_one_p   $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex

*MCO
reg ln_DPro_nh_total Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p $xb1 $xb2 
outreg2 using "Moldel2b.tex", replace ctitle(MCO Dpro) keep( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex 
*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p = IMG_one_p IS_one_p IVA_one_p ), gmm2s cluster( año_mes_semana ) 
outreg2 using "Moldel2b.tex", append ctitle(IV Dpro) keep( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


/*
*Todos los programas (TP)
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_UPZDIA_one_p = one_p), gmm2s cluster( año_mes_semana  ) first savefirst 

*FS
est restore _ivreg2_Pot_UPZDIA_one_p
outreg2 using "Modelo3_FS.tex", replace ctitle(MCO Dpro) keep( one_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_UPZDIA_one_p = one_p),  gmm2s cluster( año_mes_semana  ) first savefirst 
outreg2 using "Modelo3.tex", replace ctitle(IV Dpro) keep( Pot_UPZDIA_one_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 



*TP desagregado
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_Pobre_p Pot_dia_Vulne_p = one_Vulne_p one_Pobre_p ),  gmm2s cluster( año_mes_semana ) first savefirst  

*FS1
est restore _ivreg2_Pot_dia_Pobre_p
outreg2 using "Model4_FS.tex", replace ctitle(MCO Dpro) keep( one_Vulne_p one_Pobre_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS2
est restore _ivreg2_Pot_dia_Vulne_p
outreg2 using "Model4_FS.tex", append ctitle(MCO Dpro) keep( one_Vulne_p one_Pobre_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_Pobre_p Pot_dia_Vulne_p = one_Vulne_p one_Pobre_p ),  gmm2s cluster( año_mes_semana )  
outreg2 using "Moldel4.tex", replace ctitle(IV Dpro) keep( Pot_dia_Pobre_p Pot_dia_Vulne_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 



*Por Programa
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_FA_p Pot_dia_CM_p Pot_dia_IVA_p Pot_dia_JA_p = IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p ), gmm2s cluster( año_mes_semana ) first savefirst   

*FS1
est restore _ivreg2_Pot_dia_IMG_p
outreg2 using "Model5_FS.tex", replace ctitle(MCO Dpro) keep( IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS2
est restore _ivreg2_Pot_dia_IS_p
outreg2 using "Model5_FS.tex", append ctitle(MCO Dpro) keep( IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS3
est restore _ivreg2_Pot_dia_FA_p
outreg2 using "Model5_FS.tex", append ctitle(MCO Dpro) keep( IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS4
est restore _ivreg2_Pot_dia_CM_p
outreg2 using "Model5_FS.tex", append ctitle(MCO Dpro) keep( IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS5
est restore _ivreg2_Pot_dia_IVA_p
outreg2 using "Model5_FS.tex", append ctitle(MCO Dpro) keep( IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS6
est restore _ivreg2_Pot_dia_JA_p
outreg2 using "Model5_FS.tex", append ctitle(MCO Dpro) keep( IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_FA_p Pot_dia_CM_p Pot_dia_IVA_p Pot_dia_JA_p = IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p ), gmm2s cluster( año_mes_semana )    
outreg2 using "Moldel5.tex", replace ctitle(IV Dpro) keep( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_FA_p Pot_dia_CM_p Pot_dia_IVA_p Pot_dia_JA_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Sólo IMG
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_IMG_p = IMG_one_p), gmm2s cluster( año_mes_semana ) first savefirst    

*FS
est restore _ivreg2_Pot_dia_IMG_p
outreg2 using "Modelo6_FS.tex", replace ctitle(MCO Dpro) keep( IMG_one_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_IMG_p = IMG_one_p), gmm2s cluster( año_mes_semana )   
outreg2 using "Modelo6.tex", replace ctitle(IV Dpro) keep( Pot_dia_IMG_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Sólo IMG - desagregado
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_IMG_Pobre_p Pot_dia_IMG_Vulne_p = IMG_one_Pobre_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana ) first savefirst     

*FS1
est restore _ivreg2_Pot_dia_IMG_Pobre_p
outreg2 using "Model4_FS1.tex", replace ctitle(MCO Dpro) keep( IMG_one_Pobre_p IMG_one_Vulne_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS2
est restore _ivreg2_Pot_dia_IMG_Vulne_p
outreg2 using "Model4_FS1.tex", append ctitle(MCO Dpro) keep( IMG_one_Pobre_p IMG_one_Vulne_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_IMG_Pobre_p Pot_dia_IMG_Vulne_p = IMG_one_Pobre_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana )   
outreg2 using "Moldel7.tex", replace ctitle(IV Dpro) keep( Pot_dia_IMG_Pobre_p Pot_dia_IMG_Vulne_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 
*/


**# Bookmark #3

*****Delitos Violentos

***PMO: Sólo pagos de Programas de Transferencias Ordinarias

*MCO
reg ln_DVio_nh_total Pot_p_PMO $xb1 $xb2 
outreg2 using "Modelo1.tex", append ctitle(MCO Dvio) keep( Pot_p_PMO ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 

*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 (Pot_p_PMO = IMG_one_p IS_one_p IVA_one_p  ), gmm2s cluster( año_mes_semana  ) 
outreg2 using "Modelo1.tex", append ctitle(IV Dvio) keep( Pot_p_PMO ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*PMO desagregado
*MCO
reg ln_DVio_nh_total Pot_Pobp_PMO Pot_Vulp_PMO $xb1 $xb2 
outreg2 using "Moldel2.tex", append ctitle(MCO Dvio) keep( Pot_Pobp_PMO Pot_Vulp_PMO ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex 


*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 (Pot_Pobp_PMO Pot_Vulp_PMO =  IVA_one_Pobre_p  IS_one_Pobre_p  IMG_one_Pobre_p IVA_one_Vulne_p  IS_one_Vulne_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana ) first savefirst 
outreg2 using "Moldel2.tex", append ctitle(IV Dvio) keep( Pot_Pobp_PMO Pot_Vulp_PMO) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*PMO por programa    

*MCO
reg ln_DVio_nh_total Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p $xb1 $xb2 
outreg2 using "Moldel2b.tex", append ctitle(MCO Dvio) keep( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex 


*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 (Pot_dia_IMG_p Pot_dia_IS_p  Pot_dia_IVA_p = IMG_one_p IS_one_p IVA_one_p), gmm2s cluster( año_mes_semana ) 
outreg2 using "Moldel2b.tex", append ctitle(IV Dvio) keep( Pot_dia_IMG_p Pot_dia_IS_p  Pot_dia_IVA_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 

/*
*Todos los programas (TP)

*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 (Pot_UPZDIA_one_p = one_p),  gmm2s cluster( año_mes_semana  ) first savefirst 
outreg2 using "Modelo3.tex", append ctitle(IV Dvio) keep( Pot_UPZDIA_one_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*TP desagregado

*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 ( Pot_dia_Pobre_p Pot_dia_Vulne_p = one_Vulne_p one_Pobre_p ),  gmm2s cluster( año_mes_semana )  
outreg2 using "Moldel4.tex", append ctitle(IV Dvio) keep( Pot_dia_Pobre_p Pot_dia_Vulne_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Por Programa

*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 ( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_FA_p Pot_dia_CM_p Pot_dia_IVA_p Pot_dia_JA_p = IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p ), gmm2s cluster( año_mes_semana )    
outreg2 using "Moldel5.tex", append ctitle(IV Dvio) keep( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_FA_p Pot_dia_CM_p Pot_dia_IVA_p Pot_dia_JA_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Sólo IMG

*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 ( Pot_dia_IMG_p = IMG_one_p), gmm2s cluster( año_mes_semana )   
outreg2 using "Modelo6.tex", append ctitle(IV Dvio) keep( Pot_dia_IMG_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Sólo IMG - desagregado

*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 ( Pot_dia_IMG_Pobre_p Pot_dia_IMG_Vulne_p = IMG_one_Pobre_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana )   
outreg2 using "Moldel7.tex", append ctitle(IV Dvio) keep( Pot_dia_IMG_Pobre_p Pot_dia_IMG_Vulne_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 
*/


**# Bookmark #3

*****Violencia Domestica 

***PMO: Sólo pagos de Programas de Transferencias Ordinarias

global xb1 "indice_dis hogares_ipm L_km2 Dist_Park ATM_DIST Banc_DIST CAIs_DIST SS_DIST i.res_mov"
global xb2 "i.Localidad year#month"

*MCO
reg ln_DHog_nh_total Pot_p_PMO $xb1 $xb2 
outreg2 using "Modelo1.tex", append ctitle(MCO DHog) keep( Pot_p_PMO ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 

*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 (Pot_p_PMO = IMG_one_p IS_one_p IVA_one_p  ), gmm2s cluster( año_mes_semana  ) 
outreg2 using "Modelo1.tex", append ctitle(IV DHog) keep( Pot_p_PMO ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*PMO desagregado

*MCO
reg ln_DHog_nh_total Pot_Pobp_PMO Pot_Vulp_PMO $xb1 $xb2 
outreg2 using "Moldel2.tex", append ctitle(MCO DHog) keep( Pot_Pobp_PMO Pot_Vulp_PMO ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex 

*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 (Pot_Pobp_PMO Pot_Vulp_PMO =  IVA_one_Pobre_p  IS_one_Pobre_p  IMG_one_Pobre_p IVA_one_Vulne_p  IS_one_Vulne_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana ) first savefirst 
outreg2 using "Moldel2.tex", append ctitle(IV DHog) keep( Pot_Pobp_PMO Pot_Vulp_PMO) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*PMO por programa    
*MCO
reg ln_DHog_nh_total Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p $xb1 $xb2 
outreg2 using "Moldel2b.tex", append ctitle(MCO DHog) keep( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex 



*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 (Pot_dia_IMG_p Pot_dia_IS_p  Pot_dia_IVA_p = IMG_one_p IS_one_p IVA_one_p), gmm2s cluster( año_mes_semana )
outreg2 using "Moldel2b.tex", append ctitle(IV DHog) keep( Pot_dia_IMG_p Pot_dia_IS_p  Pot_dia_IVA_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 

/*
*Todos los programas (TP)

*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 (Pot_UPZDIA_one_p = one_p),  gmm2s cluster( año_mes_semana  ) first savefirst 
outreg2 using "Modelo3.tex", append ctitle(IV Dvio) keep( Pot_UPZDIA_one_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*TP desagregado

*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 ( Pot_dia_Pobre_p Pot_dia_Vulne_p = one_Vulne_p one_Pobre_p ),  gmm2s cluster( año_mes_semana )  
outreg2 using "Moldel4.tex", append ctitle(IV Dvio) keep( Pot_dia_Pobre_p Pot_dia_Vulne_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Por Programa

*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 ( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_FA_p Pot_dia_CM_p Pot_dia_IVA_p Pot_dia_JA_p = IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p ), gmm2s cluster( año_mes_semana )    
outreg2 using "Moldel5.tex", append ctitle(IV Dvio) keep( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_FA_p Pot_dia_CM_p Pot_dia_IVA_p Pot_dia_JA_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Sólo IMG

*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 ( Pot_dia_IMG_p = IMG_one_p), gmm2s cluster( año_mes_semana )   
outreg2 using "Modelo6.tex", append ctitle(IV Dvio) keep( Pot_dia_IMG_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Sólo IMG - desagregado

*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 ( Pot_dia_IMG_Pobre_p Pot_dia_IMG_Vulne_p = IMG_one_Pobre_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana )   
outreg2 using "Moldel7.tex", append ctitle(IV Dvio) keep( Pot_dia_IMG_Pobre_p Pot_dia_IMG_Vulne_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 
*/

***** Violemcia domestica a mujeres


gen one_p_PMO_M = IVA_one_M_p + IS_one_M_p + IMG_one_M_p
gen one_Pobp_PMO_M = IVA_one_M_Pobre_p + IS_one_M_Pobre_p + IMG_one_M_Pobre_p
gen one_Vulp_PMO_M = IVA_one_M_Vulne_p + IS_one_M_Vulne_p + IMG_one_M_Vulne_p


/* 
*SE
ivreg2 ln_DHog_nh_fem $xb1 $xb2 (Pot_p_PMO = one_p_PMO_M), gmm2s cluster( año_mes_semana  ) 
outreg2 using "Modelo8.tex", replace ctitle(IV Dvio) keep( Pot_p_PMO ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 
*/

*PMO desagregado

ivreg2 ln_DHog_nh_fem $xb1 $xb2 (Pot_Pobp_PMO Pot_Vulp_PMO = IVA_one_M_Pobre_p IS_one_M_Pobre_p IMG_one_M_Pobre_p IVA_one_M_Vulne_p IS_one_M_Vulne_p IMG_one_M_Vulne_p), gmm2s cluster( año_mes_semana ) first savefirst 
*FS1
est restore _ivreg2_Pot_Pobp_PMO
outreg2 using "Modelo8_FS.tex", replace ctitle(MCO Dpro) keep( IVA_one_M_Pobre_p IS_one_M_Pobre_p IMG_one_M_Pobre_p IVA_one_M_Vulne_p IS_one_M_Vulne_p IMG_one_M_Vulne_p ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS2
est restore _ivreg2_Pot_Vulp_PMO
outreg2 using "Modelo8_FS.tex", append ctitle(MCO Dpro) keep( IVA_one_M_Pobre_p IS_one_M_Pobre_p IMG_one_M_Pobre_p IVA_one_M_Vulne_p IS_one_M_Vulne_p IMG_one_M_Vulne_p ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex

*MCO
reg ln_DHog_nh_fem Pot_Pobp_PMO Pot_Vulp_PMO $xb1 $xb2 
outreg2 using "Modelo8.tex", replace ctitle(MCO DHog_f) keep( Pot_Pobp_PMO Pot_Vulp_PMO ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex 


*SE


reg ln_DVio_nh_fem Pot_Pobp_PMO Pot_Vulp_PMO $xb1 $xb2 

outreg2 using "Modelo8.tex", replace ctitle(MCO DHog_f) keep( Pot_Pobp_PMO Pot_Vulp_PMO ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex 


ivreg2 ln_DVio_nh_fem $xb1 $xb2 (Pot_Pobp_PMO Pot_Vulp_PMO = IVA_one_Pobre_p  IS_one_Pobre_p  IMG_one_Pobre_p IVA_one_Vulne_p  IS_one_Vulne_p IMG_one_Vulne_p), cluster( año_mes_semana ) first savefirst 

outreg2 using "Modelo8.tex", append ctitle(IV DVio_f) keep( Pot_Pobp_PMO Pot_Vulp_PMO) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


ivreg2 ln_DVio_nh_fem $xb1 $xb2 (Pot_Pobp_PMO Pot_Vulp_PMO = IVA_one_Pobre_p  IS_one_Pobre_p  IMG_one_Pobre_p IVA_one_Vulne_p  IS_one_Vulne_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana ) first savefirst 

outreg2 using "Modelo8.tex", append ctitle(MGM DVio_f) keep( Pot_Pobp_PMO Pot_Vulp_PMO) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


reg ln_DHog_nh_fem Pot_Pobp_PMO Pot_Vulp_PMO $xb1 $xb2

outreg2 using "Modelo8.tex", append ctitle(MCO DHog_f) keep( Pot_Pobp_PMO Pot_Vulp_PMO ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex 


ivreg2 ln_DHog_nh_fem $xb1 $xb2 (Pot_Pobp_PMO Pot_Vulp_PMO = IVA_one_Pobre_p  IS_one_Pobre_p  IMG_one_Pobre_p IVA_one_Vulne_p  IS_one_Vulne_p IMG_one_Vulne_p), cluster( año_mes_semana ) first savefirst 

outreg2 using "Modelo8.tex", append ctitle(IV DHog_f) keep( Pot_Pobp_PMO Pot_Vulp_PMO) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


ivreg2 ln_DHog_nh_fem $xb1 $xb2 (Pot_Pobp_PMO Pot_Vulp_PMO = IVA_one_Pobre_p  IS_one_Pobre_p  IMG_one_Pobre_p IVA_one_Vulne_p  IS_one_Vulne_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana ) first savefirst 

outreg2 using "Modelo8.tex", append ctitle(IV DHog_f) keep( Pot_Pobp_PMO Pot_Vulp_PMO) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


/*
**# Bookmark #5

*Modelación a Nivel de Día*


**# Bookmark #2
use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg2.dta", clear

keep if Fecha >= date("01mar2020", "DMY") & Fecha <= date("31dec2021", "DMY")

recode tx_efect_dia_CM tx_efect_dia_FA tx_efect_dia_IMG tx_efect_dia_IS tx_efect_dia_IVA tx_efect_dia_JA  Pot_UPZMES_one Pot_UPZMES_Monto  Pot_UPZDIA_one Pot_UPZDIA_Monto Pot_dia_CM Pot_dia_CM_1 Pot_dia_CM_2 Pot_dia_CM_3 Pot_dia_CM_4 Pot_dia_CM_5 Pot_dia_CM_Pobre Pot_dia_CM_Vulne Pot_dia_FA Pot_dia_FA_1 Pot_dia_FA_2 Pot_dia_FA_3 Pot_dia_FA_4 Pot_dia_FA_5 Pot_dia_FA_Pobre Pot_dia_FA_Vulne Pot_dia_IMG Pot_dia_IMG_1 Pot_dia_IMG_2 Pot_dia_IMG_3 Pot_dia_IMG_4 Pot_dia_IMG_5 Pot_dia_IMG_Pobre Pot_dia_IMG_Vulne Pot_dia_IS Pot_dia_IS_1 Pot_dia_IS_2 Pot_dia_IS_3 Pot_dia_IS_4 Pot_dia_IS_5 Pot_dia_IS_Pobre Pot_dia_IS_Vulne Pot_dia_IVA Pot_dia_IVA_1 Pot_dia_IVA_2 Pot_dia_IVA_3 Pot_dia_IVA_4 Pot_dia_IVA_5 Pot_dia_IVA_Pobre Pot_dia_IVA_Vulne Pot_dia_JA Pot_dia_JA_1 Pot_dia_JA_2 Pot_dia_JA_3 Pot_dia_JA_4 Pot_dia_JA_5 Pot_dia_JA_Pobre Pot_dia_JA_Vulne (mis = 0)

gen gap_gr = . 
replace gap_gr = 5 if mark_gap <= 0 & mark_gap != . 
replace gap_gr = 1 if mark_gap >= 1 & mark_gap <= 7 & mark_gap != . 
replace gap_gr = 2 if mark_gap >= 8 & mark_gap <= 14 & mark_gap != . 
replace gap_gr = 3 if mark_gap >= 15 & mark_gap <= 21 & mark_gap != . 
replace gap_gr = 4 if mark_gap >= 22 & mark_gap != . 


gen gap2_gr = . 
replace gap2_gr = 1 if mark_gap_v2 >= 0 & mark_gap_v2 <= 7 & mark_gap_v2 != . 
replace gap2_gr = 2 if mark_gap_v2 >= 8 & mark_gap_v2 <= 14 & mark_gap_v2 != . 
replace gap2_gr = 3 if mark_gap_v2 >= 15 & mark_gap_v2 <= 21 & mark_gap_v2 != . 
replace gap2_gr = 4 if mark_gap_v2 >= 22 & mark_gap_v2 != . 

encode NMB_LC_CM, gen(Localidad)

*opción 1
gen yweek = yw(year(Fecha), week(Fecha))
format yweek %tw

*opción 2
gen semana_del_mes = ceil(day / 7)

gen str año_str = string(year)
gen str mes_str = string(month, "%02.0f")
gen str semana_del_mes_str = string(semana_del_mes, "%02.0f")
gen año_mes_semana = año_str + mes_str + semana_del_mes_str

tab res_mov
replace res_mov = -1 if res_mov == 1
replace res_mov = 1 if res_mov == 3
replace res_mov = 3 if res_mov == -1


/****
*liiiindo
gen Pot_dia_Pobre = Pot_dia_CM_Pobre + Pot_dia_FA_Pobre + Pot_dia_IMG_Pobre + Pot_dia_IS_Pobre + Pot_dia_IVA_Pobre + Pot_dia_JA_Pobre
gen Pot_dia_Vulne = Pot_dia_CM_Vulne + Pot_dia_FA_Vulne + Pot_dia_IMG_Vulne + Pot_dia_IS_Vulne + Pot_dia_IVA_Vulne + Pot_dia_JA_Vulne

reg DPro_nh_total Pot_UPZMES_one DPro_nh_total_19 $xb1 $xb2 

sort UPZ Fecha

rename (DPro_nh_total_19 DVio_nh_total_19 DHog_nh_total_19 DPro_nh_fem_19 DVio_nh_fem_19 DHog_nh_fem_19) (DPro_nh_19 DVio_nh_19 DHog_nh_19 DPro_fem_19 DVio_fem_19 DHog_fem_19)

foreach var in $pot {
	gen ln_`var' =ln(`var'+1)
	gen `var'_p = (`var'/TP27_PERSO)*1000
	gen ln_`var'_p = ln((`var'/TP27_PERSO)+1)
}

foreach var in $del {
	gen ln_`var' =ln(`var'+1)
	gen ln_`var'_p = ln((`var'/TP27_PERSO)+1)
}

foreach var in $eff {
	gen ln_`var' = ln(`var'+1)
	gen `var'_p = (`var'/TP27_PERSO)*1000
	gen ln_`var'_p = ln((`var'/TP27_PERSO)+1)
}


ivreg2 ln_DPro_nh_total DPro_nh_19 $xb1 $xb2 ( Pot_UPZDIA_one_p = one_p ),  gmm2s cluster( Fecha ) first 


ivreg2 ln_DPro_nh_total DPro_nh_19 $xb1 $xb2 ( Pot_dia_Pobre_p Pot_dia_Vulne_p = one_Pobre_p one_Vulne_p ) , robust gmm2s cluster( Fecha ) first 
****/


gen Pot_dia_Pobre = Pot_dia_CM_Pobre + Pot_dia_FA_Pobre + Pot_dia_IMG_Pobre + Pot_dia_IS_Pobre + Pot_dia_IVA_Pobre + Pot_dia_JA_Pobre
gen Pot_dia_Vulne = Pot_dia_CM_Vulne + Pot_dia_FA_Vulne + Pot_dia_IMG_Vulne + Pot_dia_IS_Vulne + Pot_dia_IVA_Vulne + Pot_dia_JA_Vulne


*** 
rename (DPro_nh_total_19 DVio_nh_total_19 DHog_nh_total_19 DPro_nh_fem_19 DVio_nh_fem_19 DHog_nh_fem_19) (DPro_nh_19 DVio_nh_19 DHog_nh_19 DPro_fem_19 DVio_fem_19 DHog_fem_19)

global pot "Pot_dia_IMG_1 Pot_dia_IMG_2 Pot_dia_IMG_3 Pot_dia_IMG_4 Pot_dia_IMG_5 Pot_dia_IMG Pot_dia_IS Pot_dia_FA Pot_dia_CM Pot_dia_IVA Pot_dia_JA Pot_dia_IMG_Pobre Pot_dia_CM_Pobre Pot_dia_FA_Pobre Pot_dia_IS_Pobre Pot_dia_IVA_Pobre Pot_dia_JA_Pobre Pot_dia_Pobre Pot_dia_Vulne Pot_dia_CM_Vulne Pot_dia_FA_Vulne Pot_dia_IMG_Vulne Pot_dia_IS_Vulne Pot_dia_IVA_Vulne Pot_dia_JA_Vulne Pot_UPZMES_one Pot_UPZDIA_one"

global del "DPro_nh_total DVio_nh_total DHog_nh_total DHog_nh_fem DPro_nh_19 DVio_nh_19 DHog_nh_19 DPro_fem_19 DVio_fem_19 DHog_fem_19"

global eff "IMG_one_1 IMG_one_2 IMG_one_3 IMG_one_4 IMG_one_5 IMG_one_Pobre IMG_one_Vulne IMG_one IS_one FA_one CM_one IVA_one JA_one IMG_one_1_M IMG_one_2_M IMG_one_3_M IMG_one_4_M IMG_one_5_M IMG_one_M IS_one_M FA_one_M CM_one_M IVA_one_M JA_one_M one_Pobre one_Vulne one_M one CM_one_Vulne JA_one_Vulne FA_one_Vulne IVA_one_Vulne IS_one_Vulne CM_one_Pobre JA_one_Pobre FA_one_Pobre IVA_one_Pobre IS_one_Pobre IVA_one_M_Pobre IS_one_M_Pobre IMG_one_M_Pobre IVA_one_M_Vulne IS_one_M_Vulne IMG_one_M_Vulne"

foreach var in $pot {
	gen ln_`var' =ln(`var'+1)
	gen `var'_p = (`var'/TP27_PERSO)*1000
	gen ln_`var'_p = ln((`var'/TP27_PERSO)+1)
}

foreach var in $del {
	gen ln_`var' =ln(`var'+1)
	gen ln_`var'_p = ln((`var'/TP27_PERSO)+1)
}

foreach var in $eff {
	gen ln_`var' = ln(`var'+1)
	gen `var'_p = (`var'/TP27_PERSO)*1000
	gen ln_`var'_p = ln((`var'/TP27_PERSO)+1)
}


save "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg3dia.dta", replace

use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg3dia.dta", replace

cd "RUTA_LOCAL/Tesis/Data/regs_export"

* Consolidación PMO
gen Pot_p_PMO = Pot_dia_IMG_p + Pot_dia_IS_p + Pot_dia_IVA_p
gen one_p_PMO = IVA_one_p + IS_one_p + IMG_one_p

gen Pot_Pobp_PMO = Pot_dia_IMG_Pobre_p + Pot_dia_IS_Pobre_p + Pot_dia_IVA_Pobre_p 
gen Pot_Vulp_PMO = Pot_dia_IMG_Vulne_p + Pot_dia_IS_Vulne_p + Pot_dia_IVA_Vulne_p

gen one_Pobp_PMO = IVA_one_Pobre_p + IS_one_Pobre_p + IMG_one_Pobre_p
gen one_Vulp_PMO = IVA_one_Vulne_p + IS_one_Vulne_p + IMG_one_Vulne_p
 

*** Delitos a la propiedad ***
**# Bookmark #6

global xb1 "indice_dis hogares_ipm L_km2 Dist_Park ATM_DIST Banc_DIST CAIs_DIST i.res_mov"
global xb2 "i.Localidad year#month i.day i.week_d"

sum DPro_nh_total DVio_nh_total DHog_nh_total DHog_nh_fem Pot_p_PMO Pot_Pobp_PMO Pot_Vulp_PMO one_p_PMO one_p one_Vulne_p one_Pobre_p indice_dis hogares_ipm L_km2 Dist_Park ATM_DIST Banc_DIST CAIs_DIST  

***PMO: Sólo pagos de Programas de Transferencias Ordinarias
*FS
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_p_PMO = IMG_one_p IS_one_p IVA_one_p   ), gmm2s cluster( Fecha ) first savefirst
est restore _ivreg2_Pot_p_PMO
outreg2 using "Modelo1_FS_d.tex", replace ctitle(IV FS) keep( one_p_PMO $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex


*MCO
reg ln_DPro_nh_total Pot_p_PMO $xb1 $xb2 
outreg2 using "Modelo1_d.tex", replace ctitle(MCO Dpro) keep( Pot_p_PMO ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_p_PMO = IMG_one_p IS_one_p IVA_one_p  ), gmm2s cluster( Fecha ) 
outreg2 using "Modelo1_d.tex", append ctitle(IV Dpro) keep( Pot_p_PMO ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*PMO desagregado
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_Pobp_PMO Pot_Vulp_PMO =  IVA_one_Pobre_p  IS_one_Pobre_p  IMG_one_Pobre_p IVA_one_Vulne_p  IS_one_Vulne_p IMG_one_Vulne_p), gmm2s cluster( Fecha ) first savefirst 
*FS1
est restore _ivreg2_Pot_Pobp_PMO
outreg2 using "Model2_FS_d.tex", replace ctitle(MCO Dpro) keep( one_Pobp_PMO one_Vulp_PMO $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS2
est restore _ivreg2_Pot_Vulp_PMO
outreg2 using "Model2_FS_d.tex", append ctitle(MCO Dpro) keep( one_Pobp_PMO one_Vulp_PMO $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex


*MCO
reg ln_DPro_nh_total Pot_Pobp_PMO Pot_Vulp_PMO $xb1 $xb2 
outreg2 using "Moldel2_d.tex", replace ctitle(MCO Dpro) keep( Pot_Pobp_PMO Pot_Vulp_PMO ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex 

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_Pobp_PMO Pot_Vulp_PMO =  IVA_one_Pobre_p  IS_one_Pobre_p  IMG_one_Pobre_p IVA_one_Vulne_p  IS_one_Vulne_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana ) first savefirst 
outreg2 using "Moldel2_d.tex", append ctitle(IV Dpro) keep( Pot_Pobp_PMO Pot_Vulp_PMO) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 

*PMO por programa    
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_dia_IMG_p Pot_dia_IS_p  Pot_dia_IVA_p = IMG_one_p IS_one_p IVA_one_p) , gmm2s cluster( año_mes_semana ) first savefirst 

*FS1
est restore _ivreg2_Pot_dia_IMG_p
outreg2 using "Model2b_FS_d.tex", replace ctitle(MCO Dpro) keep( IMG_one_p IS_one_p IVA_one_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS2
est restore _ivreg2_Pot_dia_IS_p
outreg2 using "Model2b_FS_d.tex", append ctitle(MCO Dpro) keep( IMG_one_p IS_one_p IVA_one_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS2
est restore _ivreg2_Pot_dia_IVA_p
outreg2 using "Model2b_FS_d.tex", append ctitle(MCO Dpro) keep( IMG_one_p IS_one_p IVA_one_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex

*MCO
reg ln_DPro_nh_total Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p $xb1 $xb2 
outreg2 using "Moldel2b_d.tex", replace ctitle(MCO Dpro) keep( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_dia_IMG_p Pot_dia_IS_p  Pot_dia_IVA_p = IMG_one_p IS_one_p IVA_one_p), gmm2s cluster( año_mes_semana ) 
outreg2 using "Moldel2b_d.tex", append ctitle(IV Dpro) keep( Pot_dia_IMG_p Pot_dia_IS_p  Pot_dia_IVA_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


/*
*Todos los programas (TP)
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_UPZDIA_one_p = one_p), gmm2s cluster( Fecha ) first savefirst 

*FS
est restore _ivreg2_Pot_UPZDIA_one_p
outreg2 using "Modelo3_FS_d.tex", replace ctitle(MCO Dpro) keep( one_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 (Pot_UPZDIA_one_p = one_p),  gmm2s cluster( Fecha ) first savefirst 
outreg2 using "Modelo3_d.tex", replace ctitle(IV Dpro) keep( Pot_UPZDIA_one_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 



*TP desagregado
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_Pobre_p Pot_dia_Vulne_p = one_Vulne_p one_Pobre_p ),  gmm2s cluster( año_mes_semana ) first savefirst  

*FS1
est restore _ivreg2_Pot_dia_Pobre_p
outreg2 using "Model4_FS_d.tex", replace ctitle(MCO Dpro) keep( one_Vulne_p one_Pobre_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS2
est restore _ivreg2_Pot_dia_Vulne_p
outreg2 using "Model4_FS_d.tex", append ctitle(MCO Dpro) keep( one_Vulne_p one_Pobre_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_Pobre_p Pot_dia_Vulne_p = one_Vulne_p one_Pobre_p ),  gmm2s cluster( año_mes_semana )  
outreg2 using "Moldel4_d.tex", replace ctitle(IV Dpro) keep( Pot_dia_Pobre_p Pot_dia_Vulne_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 



*Por Programa
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_FA_p Pot_dia_CM_p Pot_dia_IVA_p Pot_dia_JA_p = IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p ), gmm2s cluster( año_mes_semana ) first savefirst   

*FS1
est restore _ivreg2_Pot_dia_IMG_p
outreg2 using "Model5_FS_d.tex", replace ctitle(MCO Dpro) keep( IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS2
est restore _ivreg2_Pot_dia_IS_p
outreg2 using "Model5_FS_d.tex", append ctitle(MCO Dpro) keep( IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS3
est restore _ivreg2_Pot_dia_FA_p
outreg2 using "Model5_FS_d.tex", append ctitle(MCO Dpro) keep( IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS4
est restore _ivreg2_Pot_dia_CM_p
outreg2 using "Model5_FS_d.tex", append ctitle(MCO Dpro) keep( IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS5
est restore _ivreg2_Pot_dia_IVA_p
outreg2 using "Model5_FS_d.tex", append ctitle(MCO Dpro) keep( IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS6
est restore _ivreg2_Pot_dia_JA_p
outreg2 using "Model5_FS_d.tex", append ctitle(MCO Dpro) keep( IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_FA_p Pot_dia_CM_p Pot_dia_IVA_p Pot_dia_JA_p = IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p ), gmm2s cluster( año_mes_semana )    
outreg2 using "Moldel5_d.tex", replace ctitle(IV Dpro) keep( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_FA_p Pot_dia_CM_p Pot_dia_IVA_p Pot_dia_JA_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Sólo IMG
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_IMG_p = IMG_one_p), gmm2s cluster( año_mes_semana ) first savefirst    

*FS
est restore _ivreg2_Pot_dia_IMG_p
outreg2 using "Modelo6_FS_d.tex", replace ctitle(MCO Dpro) keep( IMG_one_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_IMG_p = IMG_one_p), gmm2s cluster( año_mes_semana )   
outreg2 using "Modelo6_d.tex", replace ctitle(IV Dpro) keep( Pot_dia_IMG_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Sólo IMG - desagregado
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_IMG_Pobre_p Pot_dia_IMG_Vulne_p = IMG_one_Pobre_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana ) first savefirst     

*FS1
est restore _ivreg2_Pot_dia_IMG_Pobre_p
outreg2 using "Model4_FS1_d.tex", replace ctitle(MCO Dpro) keep( IMG_one_Pobre_p IMG_one_Vulne_p  $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex
*FS2
est restore _ivreg2_Pot_dia_IMG_Vulne_p
outreg2 using "Model4_FS1_d.tex", append ctitle(MCO Dpro) keep( IMG_one_Pobre_p IMG_one_Vulne_p $xb1 ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex

*SE
ivreg2 ln_DPro_nh_total $xb1 $xb2 ( Pot_dia_IMG_Pobre_p Pot_dia_IMG_Vulne_p = IMG_one_Pobre_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana )   
outreg2 using "Moldel7_d.tex", replace ctitle(IV Dpro) keep( Pot_dia_IMG_Pobre_p Pot_dia_IMG_Vulne_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 
*/


**# Bookmark #3

*****Delitos Violentos

***PMO: Sólo pagos de Programas de Transferencias Ordinarias

*MCO
reg ln_DVio_nh_total Pot_p_PMO $xb1 $xb2 
outreg2 using "Modelo1_d.tex", append ctitle(MCO Dvio) keep( Pot_p_PMO ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 

*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 (Pot_p_PMO = IMG_one_p IS_one_p IVA_one_p  ), gmm2s cluster( Fecha ) 
outreg2 using "Modelo1_d.tex", append ctitle(IV Dvio) keep( Pot_p_PMO ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*PMO desagregado

reg ln_DVio_nh_total Pot_Pobp_PMO Pot_Vulp_PMO $xb1 $xb2 
outreg2 using "Moldel2_d.tex", append ctitle(MCO Dvio) keep( Pot_Pobp_PMO Pot_Vulp_PMO ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex


*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 (Pot_Pobp_PMO Pot_Vulp_PMO =  IVA_one_Pobre_p  IS_one_Pobre_p  IMG_one_Pobre_p IVA_one_Vulne_p  IS_one_Vulne_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana ) first savefirst 
outreg2 using "Moldel2_d.tex", append ctitle(IV Dvio) keep( Pot_Pobp_PMO Pot_Vulp_PMO) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*PMO por programa    

*MCO
reg ln_DVio_nh_total Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p $xb1 $xb2 
outreg2 using "Moldel2b_d.tex", append ctitle(MCO Dvio) keep( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex

*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 (Pot_dia_IMG_p Pot_dia_IS_p  Pot_dia_IVA_p = IMG_one_p IS_one_p IVA_one_p), gmm2s cluster( año_mes_semana ) 
outreg2 using "Moldel2b_d.tex", append ctitle(IV Dvio) keep( Pot_dia_IMG_p Pot_dia_IS_p  Pot_dia_IVA_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 

/*
*Todos los programas (TP)

*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 (Pot_UPZDIA_one_p = one_p),  gmm2s cluster( Fecha ) first savefirst 
outreg2 using "Modelo3_d.tex", append ctitle(IV Dvio) keep( Pot_UPZDIA_one_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*TP desagregado

*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 ( Pot_dia_Pobre_p Pot_dia_Vulne_p = one_Vulne_p one_Pobre_p ),  gmm2s cluster( año_mes_semana )  
outreg2 using "Moldel4_d.tex", append ctitle(IV Dvio) keep( Pot_dia_Pobre_p Pot_dia_Vulne_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Por Programa

*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 ( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_FA_p Pot_dia_CM_p Pot_dia_IVA_p Pot_dia_JA_p = IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p ), gmm2s cluster( año_mes_semana )    
outreg2 using "Moldel5_d.tex", append ctitle(IV Dvio) keep( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_FA_p Pot_dia_CM_p Pot_dia_IVA_p Pot_dia_JA_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Sólo IMG

*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 ( Pot_dia_IMG_p = IMG_one_p), gmm2s cluster( año_mes_semana )   
outreg2 using "Modelo6_d.tex", append ctitle(IV Dvio) keep( Pot_dia_IMG_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Sólo IMG - desagregado

*SE
ivreg2 ln_DVio_nh_total $xb1 $xb2 ( Pot_dia_IMG_Pobre_p Pot_dia_IMG_Vulne_p = IMG_one_Pobre_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana )   
outreg2 using "Moldel7_d.tex", append ctitle(IV Dvio) keep( Pot_dia_IMG_Pobre_p Pot_dia_IMG_Vulne_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 
*/


**# Bookmark #3

*****Violencia Domestica 

***PMO: Sólo pagos de Programas de Transferencias Ordinarias

*MCO
reg ln_DHog_nh_total Pot_p_PMO $xb1 $xb2 
outreg2 using "Modelo1_d.tex", append ctitle(MCO DHog) keep( Pot_p_PMO ) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 

*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 (Pot_p_PMO = IMG_one_p IS_one_p IVA_one_p  ), gmm2s cluster( Fecha ) 
outreg2 using "Modelo1_d.tex", append ctitle(IV DHog) keep( Pot_p_PMO ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*PMO desagregado
*MCO
reg ln_DHog_nh_total Pot_Pobp_PMO Pot_Vulp_PMO $xb1 $xb2 
outreg2 using "Moldel2_d.tex", append ctitle(MCO DHog) keep( Pot_Pobp_PMO Pot_Vulp_PMO ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex


*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 (Pot_Pobp_PMO Pot_Vulp_PMO =  IVA_one_Pobre_p  IS_one_Pobre_p  IMG_one_Pobre_p IVA_one_Vulne_p  IS_one_Vulne_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana ) first savefirst 
outreg2 using "Moldel2_d.tex", append ctitle(IV DHog) keep( Pot_Pobp_PMO Pot_Vulp_PMO) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*PMO por programa
*MCO
reg ln_DHog_nh_total Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p $xb1 $xb2 
outreg2 using "Moldel2b_d.tex", append ctitle(MCO DHog) keep( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex
   

*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 (Pot_dia_IMG_p Pot_dia_IS_p  Pot_dia_IVA_p = IMG_one_p IS_one_p IVA_one_p), gmm2s cluster( año_mes_semana ) 
outreg2 using "Moldel2b_d.tex", append ctitle(IV DHog) keep( Pot_dia_IMG_p Pot_dia_IS_p  Pot_dia_IVA_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 

/*
*Todos los programas (TP)

*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 (Pot_UPZDIA_one_p = one_p),  gmm2s cluster( Fecha ) first savefirst 
outreg2 using "Modelo3_d.tex", append ctitle(IV Dvio) keep( Pot_UPZDIA_one_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*TP desagregado

*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 ( Pot_dia_Pobre_p Pot_dia_Vulne_p = one_Vulne_p one_Pobre_p ),  gmm2s cluster( año_mes_semana )  
outreg2 using "Moldel4_d.tex", append ctitle(IV Dvio) keep( Pot_dia_Pobre_p Pot_dia_Vulne_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Por Programa

*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 ( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_FA_p Pot_dia_CM_p Pot_dia_IVA_p Pot_dia_JA_p = IMG_one_p IS_one_p FA_one_p CM_one_p IVA_one_p JA_one_p ), gmm2s cluster( año_mes_semana )    
outreg2 using "Moldel5_d.tex", append ctitle(IV Dvio) keep( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_FA_p Pot_dia_CM_p Pot_dia_IVA_p Pot_dia_JA_p) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Sólo IMG

*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 ( Pot_dia_IMG_p = IMG_one_p), gmm2s cluster( año_mes_semana )   
outreg2 using "Modelo6_d.tex", append ctitle(IV Dvio) keep( Pot_dia_IMG_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 


*Sólo IMG - desagregado

*SE
ivreg2 ln_DHog_nh_total $xb1 $xb2 ( Pot_dia_IMG_Pobre_p Pot_dia_IMG_Vulne_p = IMG_one_Pobre_p IMG_one_Vulne_p), gmm2s cluster( año_mes_semana )   
outreg2 using "Moldel7_d.tex", append ctitle(IV Dvio) keep( Pot_dia_IMG_Pobre_p Pot_dia_IMG_Vulne_p ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 
*/

***** Violemcia domestica a mujeres


gen one_p_PMO_M = IVA_one_M_p + IS_one_M_p + IMG_one_M_p
gen one_Pobp_PMO_M = IVA_one_M_Pobre_p + IS_one_M_Pobre_p + IMG_one_M_Pobre_p
gen one_Vulp_PMO_M = IVA_one_M_Vulne_p + IS_one_M_Vulne_p + IMG_one_M_Vulne_p


/*
*SE
ivreg2 ln_DHog_nh_fem $xb1 $xb2 SS_DIST (Pot_p_PMO = one_p_PMO_M), gmm2s cluster( Fecha ) 
outreg2 using "Modelo8_d.tex", replace ctitle(IV Dvio) keep( Pot_p_PMO ) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 
*/

*PMO desagregado

*MCO
reg ln_DHog_nh_fem Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p $xb1 $xb2 
outreg2 using "Modelo8_d.tex", replace ctitle(MCO DHog_f) keep( Pot_dia_IMG_p Pot_dia_IS_p Pot_dia_IVA_p ) addtext(Controles geo, Si, Controles tiempo, Si) nocons tex


*SE
ivreg2 ln_DHog_nh_fem $xb1 $xb2 SS_DIST (Pot_Pobp_PMO Pot_Vulp_PMO = one_Pobp_PMO_M one_Vulp_PMO_M ), gmm2s cluster( año_mes_semana ) first savefirst 
outreg2 using "Modelo8_d.tex", append ctitle(IV DHog_f) keep( Pot_Pobp_PMO Pot_Vulp_PMO) addstat(Test de Subidentificacion Kleibergen-Paap, e(idstat), Test de Identificacion Debil Cragg-Donald, e(widstat)) addtext(EF dia_s, Si, EF dia_m, Si, EF Año\&Mes, Si) nocons tex 

*/




