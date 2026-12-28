* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198



*** Conversión y ajuste de archivos para merge ***
cd "RUTA_LOCAL/Tesis/"

clear
import excel "Data\SHD\Copia de Consolidado_UPZ_18 Jun 2022.xlsx", sheet("Sheet1") firstrow


gen GR = 1 if MAESTRA_HOG_GRUPO == "1. SISBEN IV A" | MAESTRA_HOG_GRUPO ==  "2. SISBEN IV B"
replace GR = 2 if MAESTRA_HOG_GRUPO == "3. SISBEN IV C"| MAESTRA_HOG_GRUPO ==  "4. SISBEN IV D"
replace GR = 3 if MAESTRA_HOG_GRUPO == "5. SISBEN III <=30.56"
replace GR = 4 if MAESTRA_HOG_GRUPO == "6. SISBEN III >30.56 y <=54.86"
replace GR = 5 if GR == .

collapse (sum) one Monto, by(UPZ GR Fecha_disp)

gen mes = substr(Fecha_disp, 3, 3)
gen year = substr(Fecha_disp, 6, 4)
gen day = substr(Fecha_disp, 1, 2)

gen month = .
replace month = 1 if mes == "ene" 
replace month = 2 if mes == "feb" 
replace month = 3 if mes == "mar" 
replace month = 4 if mes == "abr" 
replace month = 5 if mes == "may" 
replace month = 6 if mes == "jun" 
replace month = 7 if mes == "jul" 
replace month = 8 if mes == "ago" 
replace month = 9 if mes == "sep" 
replace month = 10 if mes == "oct" 
replace month = 11 if mes == "nov" 
replace month = 12 if mes == "dic" 

destring day year UPZ, replace

gen edate = mdy(month, day, year)
format edate %d

replace Monto = Monto/1000000
sort edate

reshape wide one Monto, i(edate UPZ) j(GR)

tsset UPZ edate, daily
tsfill, full

tostring UPZ, gen(UPZ_str)
replace UPZ_str = "UPZ" + UPZ_str
rename UPZ_str CMIUUPLA

save "Data\SHD\Monto_tx.dta", replace


*** SDP

*** Conversión y ajuste de archivos para merge ***
cd "RUTA_LOCAL/Tesis/"

clear
import delimited "Data\SDP\BM_IMG_22_1-2022-105939.txt"

gen GR = 1 if grupos == "1. SISBEN IV A" | grupos ==  "2. SISBEN IV B"
replace GR = 2 if grupos == "3. SISBEN IV C"| grupos ==  "4. SISBEN IV D"
replace GR = 3 if grupos == "5. SISBEN III <=30.56"
replace GR = 4 if grupos == "6. SISBEN III >30.56 y <=54.86"
replace GR = 5 if GR == .

gen count = 1 

collapse (first) count, by(cod_upz GR id)

collapse (sum) count, by(cod_upz GR)

reshape wide count, i(cod_upz) j(GR)

tostring cod_upz, gen(UPZ_str)
replace UPZ_str = "UPZ" + UPZ_str
rename UPZ_str CMIUUPLA

save "Data\SDP\hogares_sdp22.dta", replace