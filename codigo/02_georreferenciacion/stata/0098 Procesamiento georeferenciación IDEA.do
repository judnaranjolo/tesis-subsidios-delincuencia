* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198


clear all 

cd "RUTA_LOCAL/Tesis/Data"



* Importar y guardar Lote 1.xls
import excel "Georeferenciación IDECA\Lote 1.xls", sheet("Sheet0") allstring firstrow clear
save "Georeferenciación IDECA\Lote 1.dta", replace

* Importar y guardar Lote 2.xls
import excel "Georeferenciación IDECA\Lote 2.xls", sheet("Sheet0") allstring firstrow clear
save "Georeferenciación IDECA\Lote 2.dta", replace

* Importar y guardar Lote 3.xls
import excel "Georeferenciación IDECA\Lote 3.xls", sheet("Sheet0") allstring firstrow clear
save "Georeferenciación IDECA\Lote 3.dta", replace

* Importar y guardar Lote 4.xls
import excel "Georeferenciación IDECA\Lote 4.xls", sheet("Sheet0") allstring firstrow clear
save "Georeferenciación IDECA\Lote 4.dta", replace

* Importar y guardar Lote 5.xls
import excel "Georeferenciación IDECA\Lote 5.xls", sheet("Sheet0") allstring firstrow clear
save "Georeferenciación IDECA\Lote 5.dta", replace

* Append de las bases de datos y guardar como un solo archivo .dta
use "Georeferenciación IDECA\Lote 1.dta", clear
append using "Georeferenciación IDECA\Lote 2.dta"
append using "Georeferenciación IDECA\Lote 3.dta"
append using "Georeferenciación IDECA\Lote 4.dta"
append using "Georeferenciación IDECA\Lote 5.dta"

tab estado, m 

drop if estado == "false"

save "Georeferenciación IDECA\Lotes Combinados.dta", replace

