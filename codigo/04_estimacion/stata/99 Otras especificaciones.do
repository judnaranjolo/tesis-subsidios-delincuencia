* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198



/*
**# Bookmark #3
*** VARIABLE MONTO

* regresión sin controles 
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' if (Periodo == 1), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8)  reghdfe norm(-1) addabsorb(COD_UPZ_num YW) diffavg nocons

outreg2 using "Export\Regs\R`i'_r1.tex", tex replace
esttab using "Export\Regs\R`i'_rs1.tex", replace tex

xteventplot, noprepval nopostpval  



graph export "Export\Regs\P`i'_1.png", as(png) replace // 
}

* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart Precipi Nlights weighted_validations i.loc_num#YM if (Periodo == 1), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs\R`i'_r2.tex", tex replace
esttab using "Export\Regs\R`i'_rs2.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs\P`i'_2.png", as(png) replace // 
}

xteventplot, noprepval nopostpval  

* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights weighted_validations i.loc_num#YM if (Periodo == 1), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs\R`i'_r3.tex", tex replace
esttab using "Export\Regs\R`i'_rs3.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs\P`i'_3.png", as(png) replace // 
}


**# Bookmark #4
*** VARIABLE tx One



* regresión sin controles 
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' if (Periodo == 1), pol(OneTMO_perc) pre(2) post(0) overidpre(5) overidpost(8)  reghdfe norm(-1) addabsorb(COD_UPZ_num YW) diffavg nocons

outreg2 using "Export\Regs\R`i'_Oner1.tex", tex replace
esttab using "Export\Regs\R`i'_Oners1.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs\P`i'_One1.png", as(png) replace // 
}

* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart Precipi Nlights weighted_validations i.loc_num#YM if (Periodo == 1), pol(OneTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs\R`i'_Oner2.tex", tex replace
esttab using "Export\Regs\R`i'_Oners2.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs\P`i'_One2.png", as(png) replace // 
}



* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights weighted_validations i.loc_num#YM if (Periodo == 1), pol(OneTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs\R`i'_Oner3.tex", tex replace
esttab using "Export\Regs\R`i'_Oners3.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs\P`i'_One3.png", as(png) replace // 
}


**# Bookmark #3
*** VARIABLE MONTO


* regresión sin controles 
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' if (Periodo == 1), pol(tx_Monto) pre(2) post(0) overidpre(5) overidpost(8)  reghdfe norm(-1) addabsorb(COD_UPZ_num YW) diffavg nocons

outreg2 using "Export\Regs\R`i'_r1dM.tex", tex replace
esttab using "Export\Regs\R`i'_rs1dM.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs\P`i'_1dM.png", as(png) replace // 
}

* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart Precipi Nlights weighted_validations i.loc_num#YM if (Periodo == 1), pol(tx_Monto) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs\R`i'_r2dM.tex", tex replace
esttab using "Export\Regs\R`i'_rs2dM.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs\P`i'_2dM.png", as(png) replace // 
}



* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights weighted_validations i.loc_num#YM if (Periodo == 1), pol(tx_Monto) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs\R`i'_r3dM.tex", tex replace
esttab using "Export\Regs\R`i'_rs3dM.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs\P`i'_3dM.png", as(png) replace // 
}


**# Bookmark #4
*** VARIABLE tx One



* regresión sin controles 
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' if (Periodo == 1), pol(tx_one) pre(2) post(0) overidpre(5) overidpost(8)  reghdfe norm(-1) addabsorb(COD_UPZ_num YW) diffavg nocons

outreg2 using "Export\Regs\R`i'_Oner1dO.tex", tex replace
esttab using "Export\Regs\R`i'_Oners1dO.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs\P`i'_One1dO.png", as(png) replace // 
}

* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart Precipi Nlights weighted_validations i.loc_num#YM if (Periodo == 1), pol(tx_one) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs\R`i'_Oner2dO.tex", tex replace
esttab using "Export\Regs\R`i'_Oners2dO.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs\P`i'_One2dO.png", as(png) replace // 
}



* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights weighted_validations i.loc_num#YM if (Periodo == 1), pol(tx_one) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs\R`i'_Oner3dO.tex", tex replace
esttab using "Export\Regs\R`i'_Oners3dO.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs\P`i'_One3dO.png", as(png) replace // 
}





* segundas regresiones


**# Bookmark #3
*** VARIABLE MONTO

* regresión sin controles 
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8)  reghdfe norm(-1) addabsorb(COD_UPZ_num YW) diffavg nocons

outreg2 using "Export\Regs2\R`i'_r1.tex", tex replace
esttab using "Export\Regs2\R`i'_rs1.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs2\P`i'_1.png", as(png) replace // 
}

* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart Precipi Nlights weighted_validations i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs2\R`i'_r2.tex", tex replace
esttab using "Export\Regs2\R`i'_rs2.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs2\P`i'_2.png", as(png) replace // 
}



* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights weighted_validations i.loc_num#YM if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs2\R`i'_r3.tex", tex replace
esttab using "Export\Regs2\R`i'_rs3.tex", replace tex

xteventplot, noprepval nopostpval  

xteventtest, coefs(-8 -7 -6 -5 -4) 
xteventtest, coefs(-8 -7 -6 -5 -4) cumul

graph export "Export\Regs2\P`i'_3.png", as(png) replace // 
}


**# Bookmark #4
*** VARIABLE tx One



* regresión sin controles 
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' if (Periodo <= 2), pol(OneTMO_perc) pre(2) post(0) overidpre(5) overidpost(8)  reghdfe norm(-1) addabsorb(COD_UPZ_num YW) diffavg nocons

outreg2 using "Export\Regs2\R`i'_Oner1.tex", tex replace
esttab using "Export\Regs2\R`i'_Oners1.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs2\P`i'_One1.png", as(png) replace // 
}

* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart Precipi Nlights weighted_validations i.loc_num#YM if (Periodo <= 2), pol(OneTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs2\R`i'_Oner2.tex", tex replace
esttab using "Export\Regs2\R`i'_Oners2.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs2\P`i'_One2.png", as(png) replace // 
}



* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights weighted_validations i.loc_num#YM if (Periodo <= 2), pol(OneTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs2\R`i'_Oner3.tex", tex replace
esttab using "Export\Regs2\R`i'_Oners3.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs2\P`i'_One3.png", as(png) replace // 
}


**# Bookmark #3
*** VARIABLE MONTO


* regresión sin controles 
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' if (Periodo <= 2), pol(tx_Monto) pre(2) post(0) overidpre(5) overidpost(8)  reghdfe norm(-1) addabsorb(COD_UPZ_num YW) diffavg nocons

outreg2 using "Export\Regs2\R`i'_r1dM.tex", tex replace
esttab using "Export\Regs2\R`i'_rs1dM.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs2\P`i'_1dM.png", as(png) replace // 
}

* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart Precipi Nlights weighted_validations i.loc_num#YM if (Periodo <= 2), pol(tx_Monto) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs2\R`i'_r2dM.tex", tex replace
esttab using "Export\Regs2\R`i'_rs2dM.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs2\P`i'_2dM.png", as(png) replace // 
}



* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights weighted_validations i.loc_num#YM if (Periodo <= 2), pol(tx_Monto) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs2\R`i'_r3dM.tex", tex replace
esttab using "Export\Regs2\R`i'_rs3dM.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs2\P`i'_3dM.png", as(png) replace // 
}


**# Bookmark #4
*** VARIABLE tx One



* regresión sin controles 
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' if (Periodo <= 2), pol(tx_one) pre(2) post(0) overidpre(5) overidpost(8)  reghdfe norm(-1) addabsorb(COD_UPZ_num YW) diffavg nocons

outreg2 using "Export\Regs2\R`i'_Oner1dO.tex", tex replace
esttab using "Export\Regs2\R`i'_Oners1dO.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs2\P`i'_One1dO.png", as(png) replace // 
}

* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart Precipi Nlights weighted_validations i.loc_num#YM if (Periodo <= 2), pol(tx_one) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs2\R`i'_Oner2dO.tex", tex replace
esttab using "Export\Regs2\R`i'_Oners2dO.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs2\P`i'_One2dO.png", as(png) replace // 
}



* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights weighted_validations i.loc_num#YM if (Periodo <= 2), pol(tx_one) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs2\R`i'_Oner3dO.tex", tex replace
esttab using "Export\Regs2\R`i'_Oners3dO.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs2\P`i'_One3dO.png", as(png) replace // 
}

*** Tercer set de regresiones


**# Bookmark #3
*** VARIABLE MONTO

* regresión sin controles 
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8)  reghdfe norm(-1) addabsorb(COD_UPZ_num YW) diffavg nocons

outreg2 using "Export\Regs3\R`i'_r1.tex", tex replace
esttab using "Export\Regs3\R`i'_rs1.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs3\P`i'_1.png", as(png) replace // 
}

* COD_UPZ_num YW


* regresión con controles + Controlling for unit-specific trends. 
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart Precipi Nlights weighted_validations i.loc_num#YM i.COD_UPZ_num#c.YW if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

*outreg2 using "Export\Regs3\R`i'_r2.tex", tex replace
*esttab using "Export\Regs3\R`i'_rs2.tex", replace tex

xteventplot, noprepval nopostpval  

xteventtest, coefs(-8 -7 -6 -5 -4) 
xteventtest, coefs(-8 -7 -6 -5 -4) cumul

graph export "Export\Regs3\P`i'_2.png", as(png) replace // 
}


* regresión con controles + otros progamas 
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights weighted_validations i.COD_UPZ_num#c.YW  if (Periodo <= 2), pol(MontoTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs3\R`i'_r3.tex", tex replace
esttab using "Export\Regs3\R`i'_rs3.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs3\P`i'_3.png", as(png) replace // 
}


**# Bookmark #4
*** VARIABLE tx One



* regresión sin controles 
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' if (Periodo <= 2), pol(OneTMO_perc) pre(2) post(0) overidpre(5) overidpost(8)  reghdfe norm(-1) addabsorb(COD_UPZ_num YW) diffavg nocons

outreg2 using "Export\Regs3\R`i'_Oner1.tex", tex replace
esttab using "Export\Regs3\R`i'_Oners1.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs3\P`i'_One1.png", as(png) replace // 
}

* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart Precipi Nlights weighted_validations i.COD_UPZ_num#c.YW  if (Periodo <= 2), pol(OneTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs3\R`i'_Oner2.tex", tex replace
esttab using "Export\Regs3\R`i'_Oners2.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs3\P`i'_One2.png", as(png) replace // 
}



* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights weighted_validations i.COD_UPZ_num#c.YW  if (Periodo <= 2), pol(OneTMO_perc) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs3\R`i'_Oner3.tex", tex replace
esttab using "Export\Regs3\R`i'_Oners3.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs3\P`i'_One3.png", as(png) replace // 
}


**# Bookmark #3
*** VARIABLE MONTO


* regresión sin controles 
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' if (Periodo <= 2), pol(tx_Monto) pre(2) post(0) overidpre(5) overidpost(8)  reghdfe norm(-1) addabsorb(COD_UPZ_num YW) diffavg nocons

outreg2 using "Export\Regs3\R`i'_r1dM.tex", tex replace
esttab using "Export\Regs3\R`i'_rs1dM.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs3\P`i'_1dM.png", as(png) replace // 
}

* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart Precipi Nlights weighted_validations i.COD_UPZ_num#c.YW  if (Periodo <= 2), pol(tx_Monto) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

xteventtest, coefs(-8 -7 -6 -5 -4 ) 
xteventtest, coefs(-8 -7 -6 -5 -4 ) cumul

outreg2 using "Export\Regs3\R`i'_r2dM.tex", tex replace
esttab using "Export\Regs3\R`i'_rs2dM.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs3\P`i'_2dM.png", as(png) replace // 
}



* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights weighted_validations i.COD_UPZ_num#c.YW  if (Periodo <= 2), pol(tx_Monto) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs3\R`i'_r3dM.tex", tex replace
esttab using "Export\Regs3\R`i'_rs3dM.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs3\P`i'_3dM.png", as(png) replace // 
}


**# Bookmark #4
*** VARIABLE tx One



* regresión sin controles 
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' if (Periodo <= 2), pol(tx_one) pre(2) post(0) overidpre(5) overidpost(8)  reghdfe norm(-1) addabsorb(COD_UPZ_num YW) diffavg nocons

outreg2 using "Export\Regs3\R`i'_Oner1dO.tex", tex replace
esttab using "Export\Regs3\R`i'_Oners1dO.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs3\P`i'_One1dO.png", as(png) replace // 
}

* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart Precipi Nlights weighted_validations i.COD_UPZ_num#c.YW if (Periodo <= 2), pol(tx_one) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs3\R`i'_Oner2dO.tex", tex replace
esttab using "Export\Regs3\R`i'_Oners2dO.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs3\P`i'_One2dO.png", as(png) replace // 
}



**# Bookmark #1
* regresión con controles
foreach i in DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p {
	
	xtevent `i' ib3.res_mov proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves proporcion_viernes proporcion_sabado proporcion_semM Monto_TMO_PobrPart CM_Monto_perc JA_Monto_perc FA_Monto_perc Precipi Nlights weighted_validations i.COD_UPZ_num#c.YW  if (Periodo <= 2), pol(tx_one) pre(2) post(0) overidpre(5) overidpost(8) reghdfe norm(-1) diffavg nocons addabsorb(COD_UPZ_num YW) 

outreg2 using "Export\Regs3\R`i'_Oner3dO.tex", tex replace
esttab using "Export\Regs3\R`i'_Oners3dO.tex", replace tex

xteventplot, noprepval nopostpval  

graph export "Export\Regs3\P`i'_One3dO.png", as(png) replace // 
}

*/