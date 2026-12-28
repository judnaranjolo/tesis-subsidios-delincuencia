* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198

import delimited "RUTA_LOCAL/Tesis/Data/Población/poblacion-upz-bogota.csv", clear
gen UPlCodigo = "UPZ"
tostring códigoupz, replace
replace UPlCodigo = "UPZ" + códigoupz
keep UPlCodigo áreaurbana poblaciónurbana densidadurbana


drop if poblaciónurbana == . & UPlCodigo == "UPZ60"

save "RUTA_LOCAL/Tesis/Data/Población/poblacion.dta", replace 
