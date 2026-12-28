* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198


*ssc install estout
*ssc install reghdfe
*ssc install xtevent
*ssc install ftools
*ssc install outreg2
*ssc install ivreghdfe


use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg3.dta", replace

cd "RUTA_LOCAL/Tesis/"

*keep if Periodo <= 2
keep if TP27_PERSO >= 10000



tabstat YM, by(Periodo) stats(min max) format(%tm)

drop Periodo
gen Periodo = .

replace Periodo = 1 if inrange(YM, ym(2020, 3), ym(2020, 9))
replace Periodo = 2 if inrange(YM, ym(2020, 10), ym(2021, 1))
replace Periodo = 3 if inrange(YM, ym(2021, 3), ym(2021, 6))
replace Periodo = 4 if inrange(YM, ym(2021, 7), ym(2022, 2))
replace Periodo = 5 if inrange(YM, ym(2022, 3), ym(2023, 6))
replace Periodo = 99 if YM < ym(2020, 3)

tabstat YM, by(Periodo) stats(min max) format(%tm)


*regresiones definitivas
*Delitos a la propiedad
**# Bookmark #1

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)
outreg2 using "Export\RegsD_fewerM\Dpro_fewerM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\Dpro_C0_fewerM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8)  norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)
outreg2 using "Export\RegsD_fewerM\Dpro_fewerM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\Dpro_CL_fewerM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first  
outreg2 using "Export\RegsD_fewerM\Dpro_fewerM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_fewerM\Dpro_CIV_proxy_fewerM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\Dpro_CIV_fewerM.png", as(png) replace // 



* (pendiente) Exportar la primera etapa del tercer modelo 
/*
xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM COD_UPZ_num#c.YW if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
*/
sum MontoTMO_perc if Periodo <= 1


* Delitos Violentos


xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg reghdfe nocons addabsorb(COD_UPZ_num)
outreg2 using "Export\RegsD_fewerM\DVio_fewerM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\DVio_C0_fewerM.png", as(png) replace // 

xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8)  norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 

outreg2 using "Export\RegsD_fewerM\DVio_fewerM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\DVio_CL_fewerM.png", as(png) replace // 

xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsD_fewerM\DVio_fewerM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_fewerM\DVio_CIV_proxy_fewerM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\DVio_CIV_fewerM.png", as(png) replace // 





* Delitos relacionados a violencia domestica


xtevent DHog_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsD_fewerM\DHog_fewerM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\DHog_C0_fewerM.png", as(png) replace // 

xtevent DHog_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsD_fewerM\DHog_fewerM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\DHog_CL_fewerM.png", as(png) replace // 

xtevent DHog_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM  if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsD_fewerM\DHog_fewerM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_fewerM\DHog_CIV_proxy_fewerM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\DHog_CIV_fewerM.png", as(png) replace // 




* Sólo con Tx a Pobres


xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoV_perc if (Periodo <= 2), pol(MontoP_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsD_fewerM\Dpro_Pob_fewerM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\Dpro_C0_Pob_fewerM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoV_perc if (Periodo <= 2), pol(MontoP_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsD_fewerM\Dpro_Pob_fewerM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\Dpro_CL_Pob_fewerM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoV_perc if (Periodo <= 2), pol(MontoP_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsD_fewerM\Dpro_Pob_fewerM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_fewerM\Dpro_CIV_proxy_Pob_fewerM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\Dpro_CIV_Pob_fewerM.png", as(png) replace // 


sum MontoTMO_perc if Periodo <= 1




* Sólo con Tx a Vulnerables


xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoP_perc if (Periodo <= 2), pol(MontoV_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsD_fewerM\Dpro_Vul_fewerM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\Dpro_C0_Vul_fewerM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoP_perc if (Periodo <= 2), pol(MontoV_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsD_fewerM\Dpro_Vul_fewerM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\Dpro_CL_Vul_fewerM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoP_perc if (Periodo <= 2), pol(MontoV_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsD_fewerM\Dpro_Vul_fewerM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_fewerM\Dpro_CIV_proxy_Vul_fewerM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\Dpro_CIV_Vul_fewerM.png", as(png) replace // 



* Sólo con Tx a Mujeres
xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsD_fewerM\Dpro_Muj_fewerM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\Dpro_C0_Muj_fewerM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsD_fewerM\Dpro_Muj_fewerM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\Dpro_CL_Muj_fewerM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsD_fewerM\Dpro_Muj_fewerM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_fewerM\Dpro_CIV_proxy_Muj_fewerM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\Dpro_CIV_Muj_fewerM.png", as(png) replace // 



*** Delitos Violentos 


xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsD_fewerM\DVio_Muj_fewerM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\DVio_C0_Muj_fewerM.png", as(png) replace // 

xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsD_fewerM\DVio_Muj_fewerM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\DVio_CL_Muj_fewerM.png", as(png) replace // 

xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsD_fewerM\DVio_Muj_fewerM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_fewerM\DVio_CIV_proxy_Muj_fewerM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\DVio_CIV_Muj_fewerM.png", as(png) replace // 





*** Violencia domestica 

* DHog_nh_fem_p
xtevent DHog_nh_fem_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsD_fewerM\DHog_Muj_fewerM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\DHog_C0_Muj_fewerM.png", as(png) replace // 

xtevent DHog_nh_fem_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsD_fewerM\DHog_Muj_fewerM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\DHog_CL_Muj_fewerM.png", as(png) replace // 

xtevent DHog_nh_fem_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsD_fewerM\DHog_Muj_fewerM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_fewerM\DHog_CIV_proxy_Muj_fewerM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_fewerM\DHog_CIV_Muj_fewerM.png", as(png) replace // 




*ssc install estout
*ssc install reghdfe
*ssc install xtevent
*ssc install ftools
*ssc install outreg2
*ssc install ivreghdfe


use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg3.dta", replace

cd "RUTA_LOCAL/Tesis/"


*keep if Periodo <= 2
keep if TP27_PERSO >= 10000

tabstat YM, by(Periodo) stats(min max) format(%tm)

drop Periodo
gen Periodo = .

replace Periodo = 1 if inrange(YM, ym(2020, 3), ym(2020, 9))
replace Periodo = 2 if inrange(YM, ym(2020, 10), ym(2021, 5))
replace Periodo = 3 if inrange(YM, ym(2021, 6), ym(2021, 6))
replace Periodo = 4 if inrange(YM, ym(2021, 7), ym(2022, 2))
replace Periodo = 5 if inrange(YM, ym(2022, 3), ym(2023, 6))
replace Periodo = 99 if YM < ym(2020, 3)

tabstat YM, by(Periodo) stats(min max) format(%tm)

*regresiones definitivas
*Delitos a la propiedad
**# Bookmark #1

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)
outreg2 using "Export\RegsD_moreM\Dpro_moreM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\Dpro_C0_moreM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8)  norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)
outreg2 using "Export\RegsD_moreM\Dpro_moreM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\Dpro_CL_moreM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first  
outreg2 using "Export\RegsD_moreM\Dpro_moreM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_moreM\Dpro_CIV_proxy_moreM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\Dpro_CIV_moreM.png", as(png) replace // 



* (pendiente) Exportar la primera etapa del tercer modelo 
/*
xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM COD_UPZ_num#c.YW if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
*/
sum MontoTMO_perc if Periodo <= 1


* Delitos Violentos


xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg reghdfe nocons addabsorb(COD_UPZ_num)
outreg2 using "Export\RegsD_moreM\DVio_moreM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\DVio_C0_moreM.png", as(png) replace // 

xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8)  norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 

outreg2 using "Export\RegsD_moreM\DVio_moreM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\DVio_CL_moreM.png", as(png) replace // 

xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsD_moreM\DVio_moreM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_moreM\DVio_CIV_proxy_moreM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\DVio_CIV_moreM.png", as(png) replace // 





* Delitos relacionados a violencia domestica


xtevent DHog_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsD_moreM\DHog_moreM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\DHog_C0_moreM.png", as(png) replace // 

xtevent DHog_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsD_moreM\DHog_moreM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\DHog_CL_moreM.png", as(png) replace // 

xtevent DHog_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc  CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsD_moreM\DHog_moreM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_moreM\DHog_CIV_proxy_moreM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\DHog_CIV_moreM.png", as(png) replace // 




* Sólo con Tx a Pobres


xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoV_perc if (Periodo <= 2), pol(MontoP_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsD_moreM\Dpro_Pob_moreM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\Dpro_C0_Pob_moreM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoV_perc if (Periodo <= 2), pol(MontoP_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsD_moreM\Dpro_Pob_moreM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\Dpro_CL_Pob_moreM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoV_perc if (Periodo <= 2), pol(MontoP_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsD_moreM\Dpro_Pob_moreM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_moreM\Dpro_CIV_proxy_Pob_moreM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\Dpro_CIV_Pob_moreM.png", as(png) replace // 


sum MontoTMO_perc if Periodo <= 1




* Sólo con Tx a Vulnerables


xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoP_perc if (Periodo <= 2), pol(MontoV_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsD_moreM\Dpro_Vul_moreM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\Dpro_C0_Vul_moreM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoP_perc if (Periodo <= 2), pol(MontoV_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsD_moreM\Dpro_Vul_moreM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\Dpro_CL_Vul_moreM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoP_perc if (Periodo <= 2), pol(MontoV_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsD_moreM\Dpro_Vul_moreM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_moreM\Dpro_CIV_proxy_Vul_moreM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\Dpro_CIV_Vul_moreM.png", as(png) replace // 



* Sólo con Tx a Mujeres
xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsD_moreM\Dpro_Muj_moreM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\Dpro_C0_Muj_moreM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsD_moreM\Dpro_Muj_moreM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\Dpro_CL_Muj_moreM.png", as(png) replace // 

xtevent DPro_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsD_moreM\Dpro_Muj_moreM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_moreM\Dpro_CIV_proxy_Muj_moreM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\Dpro_CIV_Muj_moreM.png", as(png) replace // 



*** Delitos Violentos 


xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsD_moreM\DVio_Muj_moreM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\DVio_C0_Muj_moreM.png", as(png) replace // 

xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsD_moreM\DVio_Muj_moreM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\DVio_CL_Muj_moreM.png", as(png) replace // 

xtevent DVio_nh_total_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsD_moreM\DVio_Muj_moreM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_moreM\DVio_CIV_proxy_Muj_moreM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\DVio_CIV_Muj_moreM.png", as(png) replace // 





*** Violencia domestica 

* DHog_nh_fem_p
xtevent DHog_nh_fem_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num)  
outreg2 using "Export\RegsD_moreM\DHog_Muj_moreM.tex", replace tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\DHog_C0_Muj_moreM.png", as(png) replace // 

xtevent DHog_nh_fem_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM  Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights TM_p i.loc_num#YM COD_UPZ_num#c.YW MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg nocons reghdfe addabsorb(COD_UPZ_num) 
outreg2 using "Export\RegsD_moreM\DHog_Muj_moreM.tex", append tex

xteventtest, coefs(-8 -7 -6 -5 -4)
xteventtest, coefs(-8 -7 -6 -5 -4) cumul
xteventtest, constanteff
xteventtest, overidpost(8)

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\DHog_CL_Muj_moreM.png", as(png) replace // 

xtevent DHog_nh_fem_p proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights i.loc_num#YM MontoH_perc if (Periodo <= 2), pol(MontoM_perc) pre(2) post(0) overidpre(5) overidpost(8) norm(-1) diffavg proxy(TM_p) first
outreg2 using "Export\RegsD_moreM\DHog_Muj_moreM.tex", append tex

xteventplot, overlay(iv) 
graph export "Export\RegsD_moreM\DHog_CIV_proxy_Muj_moreM.png", as(png) replace // 

xteventplot, noprepval nopostpval  
graph export "Export\RegsD_moreM\DHog_CIV_Muj_moreM.png", as(png) replace // 




