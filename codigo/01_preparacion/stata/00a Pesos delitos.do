* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198

cd "RUTA_LOCAL/Tesis/Data/SIEDCO"


* Crear base con promedio de penas y grupo de cada delito
clear
input str30 delito float promedio_meses str10 grupo
"HURTO A PERSONAS"              70     "propiedad"
"HURTO DE BICICLETAS"           70     "propiedad"
"HURTO DE CELULARES"            70     "propiedad"
"HURTO ABIGEATO"                90     "propiedad"
"HURTO A COMERCIO"             106     "propiedad"
"HURTO AUTOMOTORES"            106     "propiedad"
"HURTO MOTOCICLETAS"           106     "propiedad"
"HURTO PIRATERIA TERRESTRE"    126     "propiedad"
"HURTO A ENTIDADES FINANCIERAS"126     "propiedad"
"HURTO A RESIDENCIAS"          126     "propiedad"
"LESIONES PERSONALES"           53     "violentos"
"AMENAZAS"                      72     "violentos"
"HOMICIDIOS"                   329     "violentos"
"VIOLENCIA INTRAFAMILIAR"       72     "total"
end

* Incluir todos los delitos en el índice total
gen grupo_total = grupo
replace grupo_total = "total" if inlist(grupo, "propiedad", "violentos")

* Calcular suma total de penas por grupo
egen total_grupo_propiedad = total(promedio_meses) if grupo == "propiedad"
egen total_grupo_violentos  = total(promedio_meses) if grupo == "violentos"
egen total_grupo_total      = total(promedio_meses) if grupo_total == "total"

* Calcular ponderadores
gen peso_propiedad = promedio_meses / total_grupo_propiedad if grupo == "propiedad"
gen peso_violentos = promedio_meses / total_grupo_violentos if grupo == "violentos"
gen peso_total     = promedio_meses / total_grupo_total     if grupo_total == "total"

format peso_* %9.4f

drop promedio_meses grupo grupo_total total_grupo_propiedad total_grupo_violentos total_grupo_total

save "Siedco_Ponderadores.dta", replace
