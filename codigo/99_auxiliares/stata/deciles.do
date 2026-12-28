* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198

use "RUTA_LOCAL/Tesis/Data/Med Pob DANE/Hogares.dta" , clear 

tab dominio 
keep if dominio == "BOGOTA"

gen ingpos = ingtotug if ingtotug > 0
xtile decil_ing = ingpos, n(10)
collapse (mean) ingreso_prom=ingtotug, by(decil_ing)

use "RUTA_LOCAL/Tesis/Data/Med Pob DANE/Hogares.dta" , clear 

keep if dominio == "BOGOTA"

gen ingpos = ingtotugarr if ingtotugarr > 0
xtile decil_ing = ingpos, n(10)
collapse (mean) ingreso_prom=ingtotugarr, by(decil_ing)


