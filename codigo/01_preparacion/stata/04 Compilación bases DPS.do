* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198

clear all 



*** Conversión y ajuste de archivos para merge ***
cd "RUTA_LOCAL/Tesis/"


*** COLOMBIA MAYOR ***
import excel "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\año2020_Anonimizada.xlsx", sheet("año2020_Anonimizada") cellrange(A4:M595814) firstrow allstring clear

local variables VIGENCIA CODBENEFICIARIOHASH SEXOBENEFICIARIO FUENTEINSCRIPCION PUNTAJE_SISBEN CATEGORIA_NIVEL_SISBENIV CICLODEPAGO VALORPROGRAMADO COBRADO FECHADECOBRO DIRECCION LOCALIDADCOMUNA BARRIO 

foreach var of local variables {
    codebook `var'
}

tab CATEGORIA_NIVEL_SISBENIV, m
*drop CATEGORIA_NIVEL_SISBENIV

duplicates report CODBENEFICIARIOHASH
* esta es la llave por beneficiario.

tab PUNTAJE_SISBEN, m 
tab PUNTAJE_SISBEN if PUNTAJE_SISBEN == "0"
* Existen muchso valores = 0, esto podría ser valores faltantes.  ( 0 |    584,756 )

tab COBRADO
replace COBRADO = "NO" if COBRADO == ""
*Las transacciones invalidas o no alcanzadas, se encuentran marcadas dentro de la vigencia respectiva y el ciclo de pago. Las transacciones no completadas no cuentan con fecha. 

gen PROGRAMA = "ColombiaMayor"

save "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2020.dta", replace 


import excel "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\año2021_Anonimizada.xlsx", sheet("año2021_Anonimizada") cellrange(A4:M602058) allstring firstrow clear

local variables VIGENCIA CODBENEFICIARIOHASH SEXOBENEFICIARIO FUENTEINSCRIPCION PUNTAJE_SISBEN CATEGORIA_NIVEL_SISBENIV CICLODEPAGO VALORPROGRAMADO COBRADO FECHADECOBRO DIRECCION LOCALIDADCOMUNA BARRIO 

foreach var of local variables {
    codebook `var'
}

tab CATEGORIA_NIVEL_SISBENIV, m
*drop CATEGORIA_NIVEL_SISBENIV

duplicates report CODBENEFICIARIOHASH
* esta es la llave por beneficiario.

tab PUNTAJE_SISBEN, m 
tab PUNTAJE_SISBEN if PUNTAJE_SISBEN == "0"
* Existen muchso valores = 0, esto podría ser valores faltantes.  (  0 |    590,664 )

tab COBRADO
replace COBRADO = "NO" if COBRADO == ""
*Las transacciones invalidas o no alcanzadas, se encuentran marcadas dentro de la vigencia respectiva y el ciclo de pago. Las transacciones no completadas no cuentan con fecha. 

gen PROGRAMA = "ColombiaMayor"

save "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2021.dta", replace 



import excel "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\año2022_Anonimizada.xlsx", sheet("año2022_Anonimizada") cellrange(A4:M603727) firstrow allstring clear

local variables VIGENCIA CODBENEFICIARIOHASH SEXOBENEFICIARIO FUENTEINSCRIPCION PUNTAJE_SISBEN CATEGORIA_NIVEL_SISBENIV CICLODEPAGO VALORPROGRAMADO COBRADO FECHADECOBRO DIRECCION LOCALIDADCOMUNA BARRIO 

foreach var of local variables {
    codebook `var'
}

tab CATEGORIA_NIVEL_SISBENIV, m
*drop CATEGORIA_NIVEL_SISBENIV

duplicates report CODBENEFICIARIOHASH
* esta es la llave por beneficiario.

tab PUNTAJE_SISBEN, m 
tab PUNTAJE_SISBEN if PUNTAJE_SISBEN == "0"
* Existen muchso valores = 0, esto podría ser valores faltantes.  (  0 |    579,950 )

tab COBRADO
replace COBRADO = "NO" if COBRADO == ""
*Las transacciones invalidas o no alcanzadas, se encuentran marcadas dentro de la vigencia respectiva y el ciclo de pago. Las transacciones no completadas no cuentan con fecha. 

gen PROGRAMA = "ColombiaMayor"

save "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2022.dta", replace 


import excel "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\año2023_Anonimizada.xlsx", sheet("año2023_Anonimizada") cellrange(A4:M198551) allstring firstrow clear

local variables VIGENCIA CODBENEFICIARIOHASH SEXOBENEFICIARIO FUENTEINSCRIPCION PUNTAJE_SISBEN CATEGORIA_NIVEL_SISBENIV CICLODEPAGO VALORPROGRAMADO COBRADO FECHADECOBRO DIRECCION LOCALIDADCOMUNA BARRIO 

foreach var of local variables {
    codebook `var'
}

tab CATEGORIA_NIVEL_SISBENIV, m
*drop CATEGORIA_NIVEL_SISBENIV

duplicates report CODBENEFICIARIOHASH
* esta es la llave por beneficiario.

tab PUNTAJE_SISBEN, m 
tab PUNTAJE_SISBEN if PUNTAJE_SISBEN == "0"
* Existen muchso valores = 0, esto podría ser valores faltantes.  (  0 |  187,714 )

tab COBRADO
replace COBRADO = "NO" if COBRADO == ""
*Las transacciones invalidas o no alcanzadas, se encuentran marcadas dentro de la vigencia respectiva y el ciclo de pago. Las transacciones no completadas no cuentan con fecha. 

gen PROGRAMA = "ColombiaMayor"

save "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2023.dta", replace 



*** DEVOLUCIÓN DEL IVA ***
import delimited "Data\DPS\BD PROGRAMAS\Devolución del IVA\BD_COMPIVA_2020_21072023.csv", stringcols(_all) clear

rename (id vigencia codbeneficiario sexo_beneficiario focalizador puntaje_sisben3 puntaje_sisben4 ciclo_pago valor_programado cobrado fecha_cobro direccion localidad barrio) (ID VIGENCIA CODBENEFICIARIO SEXO_BENEFICIARIO FOCALIZADOR PUNTAJE_SISBEN3 PUNTAJE_SISBEN4 CICLO_PAGO VALOR_PROGRAMADO COBRADO FECHA_COBRO DIRECCION LOCALIDAD BARRIO)

local variables ID VIGENCIA CODBENEFICIARIO SEXO_BENEFICIARIO FOCALIZADOR PUNTAJE_SISBEN3 PUNTAJE_SISBEN4 CICLO_PAGO VALOR_PROGRAMADO COBRADO FECHA_COBRO DIRECCION LOCALIDAD BARRIO 

foreach var of local variables {
    codebook `var'
}

tab PUNTAJE_SISBEN4, m
*drop PUNTAJE_SISBEN4

duplicates report CODBENEFICIARIO
* esta es la llave por beneficiario.

tab PUNTAJE_SISBEN3, m 
tab PUNTAJE_SISBEN3 if PUNTAJE_SISBEN3 == "0"
* missing  ( . |      8,405  )

tab COBRADO

gen PROGRAMA = "Devolución del IVA"

save "Data\DPS\BD PROGRAMAS\Devolución del IVA\Devolución_del_IVA_2020.dta", replace 

import delimited "Data\DPS\BD PROGRAMAS\Devolución del IVA\BD_COMPIVA_2021_2022_21072023.csv", stringcols(_all) clear

rename (id vigencia codbeneficiario sexo_beneficiario focalizador puntaje_sisben3 puntaje_sisben4 ciclo_pago valor_programado cobrado fecha_cobro direccion localidad barrio) (ID VIGENCIA CODBENEFICIARIO SEXO_BENEFICIARIO FOCALIZADOR PUNTAJE_SISBEN3 PUNTAJE_SISBEN4 CICLO_PAGO VALOR_PROGRAMADO COBRADO FECHA_COBRO DIRECCION LOCALIDAD BARRIO)

local variables ID VIGENCIA CODBENEFICIARIO SEXO_BENEFICIARIO FOCALIZADOR PUNTAJE_SISBEN3 PUNTAJE_SISBEN4 CICLO_PAGO VALOR_PROGRAMADO COBRADO FECHA_COBRO DIRECCION LOCALIDAD BARRIO 

foreach var of local variables {
    codebook `var'
}

tab PUNTAJE_SISBEN4, m
*drop PUNTAJE_SISBEN4

duplicates report CODBENEFICIARIO
* esta es la llave por beneficiario.

tab PUNTAJE_SISBEN3, m 
tab PUNTAJE_SISBEN3 if PUNTAJE_SISBEN3 == "0"
* missing  (  . |    535,177   )

tab COBRADO

gen PROGRAMA = "Devolución del IVA"

save "Data\DPS\BD PROGRAMAS\Devolución del IVA\Devolución_del_IVA_2021&2022.dta", replace 


*** Familias en Acción ***
import delimited "Data\DPS\BD PROGRAMAS\Familias en Acción\Reporte_liquidados_FA_Vigencia2018.csv", stringcols(_all) clear delimiter(";")

rename (vigencia codfamilia_anonimizado codbeneficiario_anonimizado sexotitular sexobeneficiario focalizador puntajesisben nro_pago valorliquidado cobrado fechacobro direccion localidad barrio) (VIGENCIA CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO SEXOTITULAR SEXOBENEFICIARIO FOCALIZADOR PUNTAJESISBEN NRO_PAGO VALORLIQUIDADO COBRADO FECHACOBRO DIRECCION LOCALIDAD BARRIO)

/*
local variables VIGENCIA CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO SEXOTITULAR SEXOBENEFICIARIO FOCALIZADOR PUNTAJESISBEN NRO_PAGO VALORLIQUIDADO COBRADO FECHACOBRO DIRECCION LOCALIDAD BARRIO

foreach var of local variables {
    codebook `var'
}

tab PUNTAJESISBEN, m

duplicates report CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO NRO_PAGO
* esta es la llave por hogar - beneficiario - #Pago

tab PUNTAJESISBEN if PUNTAJESISBEN == "", m 
* Existen muchso valores = 0, esto podría ser valores faltantes.  ( 0 |   262,774 )

tab COBRADO, m 
*La base incluye además de las transacciones los integrantes de los hogares (al parece los que pueden recibir)
*/
gen PROGRAMA = "Familias en Acción"

* Una de los primeros filtros puede ser eliminar los registros que contiene a los individuos sin registro de pagos. 
*Preliminarmente se eliminan estos registros

drop if VALORLIQUIDADO == ""

save "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_2018.dta", replace 


import delimited "Data\DPS\BD PROGRAMAS\Familias en Acción\Reporte_liquidados_FA_Vigencia2019.csv", stringcols(_all) clear  delimiter(";")

rename (vigencia codfamilia_anonimizado codbeneficiario_anonimizado sexotitular sexobeneficiario focalizador puntajesisben nro_pago valorliquidado cobrado fechacobro direccion localidad barrio) (VIGENCIA CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO SEXOTITULAR SEXOBENEFICIARIO FOCALIZADOR PUNTAJESISBEN NRO_PAGO VALORLIQUIDADO COBRADO FECHACOBRO DIRECCION LOCALIDAD BARRIO)
/*
duplicates report CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO NRO_PAGO
/*
Duplicates in terms of CODFAMILIA_ANONIMIZADO NRO_PAGO

--------------------------------------
   Copies | Observations       Surplus
----------+---------------------------
        1 |       225026             0
--------------------------------------
*/

local variables VIGENCIA CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO SEXOTITULAR SEXOBENEFICIARIO FOCALIZADOR PUNTAJESISBEN NRO_PAGO VALORLIQUIDADO COBRADO FECHACOBRO DIRECCION LOCALIDAD BARRIO

foreach var of local variables {
    codebook `var'
}

tab PUNTAJESISBEN, m
*drop PUNTAJESISBEN

duplicates report CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO NRO_PAGO
* esta es la llave por hogar - beneficiario - #Pago

tab PUNTAJESISBEN if PUNTAJESISBEN == "", m 
* Existen muchso valores = 0, esto podría ser valores faltantes.  ( 0 |   262,774 )

tab COBRADO, m 
*La base incluye además de las transacciones los integrantes de los hogares (al parece los que pueden recibir)
*/
gen PROGRAMA = "Familias en Acción"

* Una de los primeros filtros puede ser eliminar los registros que contiene a los individuos sin registro de pagos. 
*Preliminarmente se eliminan estos registros

drop if VALORLIQUIDADO == ""

save "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_2019.dta", replace 



import delimited "Data\DPS\BD PROGRAMAS\Familias en Acción\Reporte_liquidados_FA_Vigencia2020.csv", stringcols(_all) clear  delimiter(";")

rename (vigencia codfamilia_anonimizado codbeneficiario_anonimizado sexotitular sexobeneficiario focalizador puntajesisben nro_pago valorliquidado cobrado fechacobro direccion localidad barrio) (VIGENCIA CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO SEXOTITULAR SEXOBENEFICIARIO FOCALIZADOR PUNTAJESISBEN NRO_PAGO VALORLIQUIDADO COBRADO FECHACOBRO DIRECCION LOCALIDAD BARRIO)
/*
duplicates report CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO NRO_PAGO
/*
Duplicates in terms of CODFAMILIA_ANONIMIZADO NRO_PAGO

--------------------------------------
   Copies | Observations       Surplus
----------+---------------------------
        1 |       225026             0
--------------------------------------
*/

local variables VIGENCIA CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO SEXOTITULAR SEXOBENEFICIARIO FOCALIZADOR PUNTAJESISBEN NRO_PAGO VALORLIQUIDADO COBRADO FECHACOBRO DIRECCION LOCALIDAD BARRIO

foreach var of local variables {
    codebook `var'
}

tab PUNTAJESISBEN, m
*drop PUNTAJESISBEN

duplicates report CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO NRO_PAGO
* esta es la llave por hogar - beneficiario - #Pago

tab PUNTAJESISBEN if PUNTAJESISBEN == "", m 
* Existen muchso valores = 0, esto podría ser valores faltantes.  ( 0 |   262,774 )

tab COBRADO, m 
*La base incluye además de las transacciones los integrantes de los hogares (al parece los que pueden recibir)
*/
gen PROGRAMA = "Familias en Acción"

* Una de los primeros filtros puede ser eliminar los registros que contiene a los individuos sin registro de pagos. 
*Preliminarmente se eliminan estos registros

drop if VALORLIQUIDADO == ""

save "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_2020.dta", replace 



import delimited "Data\DPS\BD PROGRAMAS\Familias en Acción\Reporte_liquidados_FA_Vigencia2021.csv", stringcols(_all) clear  delimiter(";")

rename (vigencia codfamilia_anonimizado codbeneficiario_anonimizado sexotitular sexobeneficiario focalizador puntajesisben nro_pago valorliquidado cobrado fechacobro direccion localidad barrio) (VIGENCIA CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO SEXOTITULAR SEXOBENEFICIARIO FOCALIZADOR PUNTAJESISBEN NRO_PAGO VALORLIQUIDADO COBRADO FECHACOBRO DIRECCION LOCALIDAD BARRIO)
/*
duplicates report CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO NRO_PAGO
/*
Duplicates in terms of CODFAMILIA_ANONIMIZADO NRO_PAGO

--------------------------------------
   Copies | Observations       Surplus
----------+---------------------------
        1 |       225026             0
--------------------------------------
*/

local variables VIGENCIA CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO SEXOTITULAR SEXOBENEFICIARIO FOCALIZADOR PUNTAJESISBEN NRO_PAGO VALORLIQUIDADO COBRADO FECHACOBRO DIRECCION LOCALIDAD BARRIO

foreach var of local variables {
    codebook `var'
}

tab PUNTAJESISBEN, m
*drop PUNTAJESISBEN

duplicates report CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO NRO_PAGO
* esta es la llave por hogar - beneficiario - #Pago

tab PUNTAJESISBEN if PUNTAJESISBEN == "", m 
* Existen muchso valores = 0, esto podría ser valores faltantes.  ( 0 |   262,774 )

tab COBRADO, m 
*La base incluye además de las transacciones los integrantes de los hogares (al parece los que pueden recibir)
*/
gen PROGRAMA = "Familias en Acción"

* Una de los primeros filtros puede ser eliminar los registros que contiene a los individuos sin registro de pagos. 
*Preliminarmente se eliminan estos registros

drop if VALORLIQUIDADO == ""

save "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_2021.dta", replace 


import delimited "Data\DPS\BD PROGRAMAS\Familias en Acción\Reporte_liquidados_FA_Vigencia2022.csv", stringcols(_all) clear  delimiter(";")

rename (vigencia codfamilia_anonimizado codbeneficiario_anonimizado sexotitular sexobeneficiario focalizador puntajesisben nro_pago valorliquidado cobrado fechacobro direccion localidad barrio) (VIGENCIA CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO SEXOTITULAR SEXOBENEFICIARIO FOCALIZADOR PUNTAJESISBEN NRO_PAGO VALORLIQUIDADO COBRADO FECHACOBRO DIRECCION LOCALIDAD BARRIO)
/*
duplicates report CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO NRO_PAGO
/*
Duplicates in terms of CODFAMILIA_ANONIMIZADO NRO_PAGO

--------------------------------------
   Copies | Observations       Surplus
----------+---------------------------
        1 |       225026             0
--------------------------------------
*/

local variables VIGENCIA CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO SEXOTITULAR SEXOBENEFICIARIO FOCALIZADOR PUNTAJESISBEN NRO_PAGO VALORLIQUIDADO COBRADO FECHACOBRO DIRECCION LOCALIDAD BARRIO

foreach var of local variables {
    codebook `var'
}

tab PUNTAJESISBEN, m
*drop PUNTAJESISBEN

duplicates report CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO NRO_PAGO
* esta es la llave por hogar - beneficiario - #Pago

tab PUNTAJESISBEN if PUNTAJESISBEN == "", m 
* Existen muchso valores = 0, esto podría ser valores faltantes.  ( 0 |   262,774 )

tab COBRADO, m 
*La base incluye además de las transacciones los integrantes de los hogares (al parece los que pueden recibir)
*/
gen PROGRAMA = "Familias en Acción"

* Una de los primeros filtros puede ser eliminar los registros que contiene a los individuos sin registro de pagos. 
*Preliminarmente se eliminan estos registros

drop if VALORLIQUIDADO == ""

save "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_2022.dta", replace 



import delimited "Data\DPS\BD PROGRAMAS\Familias en Acción\Reporte_liquidados_TRC_Vigencia2023.csv", stringcols(_all) clear  delimiter(";")

rename (vigencia codfamilia_anonimizado codbeneficiario_anonimizado sexotitular sexobeneficiario focalizador clasificacionsisben nro_pago valorliquidado cobrado fechacobro direccion localidad barrio) (VIGENCIA CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO SEXOTITULAR SEXOBENEFICIARIO FOCALIZADOR PUNTAJESISBEN NRO_PAGO VALORLIQUIDADO COBRADO FECHACOBRO DIRECCION LOCALIDAD BARRIO)
/*
duplicates report CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO NRO_PAGO
/*
Duplicates in terms of CODFAMILIA_ANONIMIZADO NRO_PAGO

--------------------------------------
   Copies | Observations       Surplus
----------+---------------------------
        1 |       225026             0
--------------------------------------
*/

local variables VIGENCIA CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO SEXOTITULAR SEXOBENEFICIARIO FOCALIZADOR PUNTAJESISBEN NRO_PAGO VALORLIQUIDADO COBRADO FECHACOBRO DIRECCION LOCALIDAD BARRIO

foreach var of local variables {
    codebook `var'
}

tab PUNTAJESISBEN, m
*drop PUNTAJESISBEN

duplicates report CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO NRO_PAGO
* esta es la llave por hogar - beneficiario - #Pago

tab PUNTAJESISBEN if PUNTAJESISBEN == "", m 
* Existen muchso valores = 0, esto podría ser valores faltantes.  ( 0 |   262,774 )

tab COBRADO, m 
*La base incluye además de las transacciones los integrantes de los hogares (al parece los que pueden recibir)
*/
gen PROGRAMA = "Familias en Acción"

* Una de los primeros filtros puede ser eliminar los registros que contiene a los individuos sin registro de pagos. 
*Preliminarmente se eliminan estos registros

drop if VALORLIQUIDADO == ""

save "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_2023.dta", replace 


import delimited "Data\DPS\BD PROGRAMAS\Familias en Acción\Reporte_liquidados_FA_Extraordinarios.csv", stringcols(_all) clear  delimiter(";")

rename (vigencia codfamilia_anonimizado codbeneficiario_anonimizado sexotitular sexobeneficiario focalizador puntajesisben nro_pago valorliquidado cobrado fechacobro direccion localidad barrio) (VIGENCIA CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO SEXOTITULAR SEXOBENEFICIARIO FOCALIZADOR PUNTAJESISBEN NRO_PAGO VALORLIQUIDADO COBRADO FECHACOBRO DIRECCION LOCALIDAD BARRIO)
/*
duplicates report CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO NRO_PAGO
/*
Duplicates in terms of CODFAMILIA_ANONIMIZADO NRO_PAGO

--------------------------------------
   Copies | Observations       Surplus
----------+---------------------------
        1 |       225026             0
--------------------------------------
*/

local variables VIGENCIA CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO SEXOTITULAR SEXOBENEFICIARIO FOCALIZADOR PUNTAJESISBEN NRO_PAGO VALORLIQUIDADO COBRADO FECHACOBRO DIRECCION LOCALIDAD BARRIO

foreach var of local variables {
    codebook `var'
}

tab PUNTAJESISBEN, m
*drop PUNTAJESISBEN

duplicates report CODFAMILIA_ANONIMIZADO CODBENEFICIARIO_ANONIMIZADO NRO_PAGO
* esta es la llave por hogar - beneficiario - #Pago

tab PUNTAJESISBEN if PUNTAJESISBEN == "", m 
* Existen muchso valores = 0, esto podría ser valores faltantes.  ( 0 |   262,774 )

tab COBRADO, m 
*La base incluye además de las transacciones los integrantes de los hogares (al parece los que pueden recibir)
*/
gen PROGRAMA = "Familias en Acción _e"

* Una de los primeros filtros puede ser eliminar los registros que contiene a los individuos sin registro de pagos. 
*Preliminarmente se eliminan estos registros

drop if VALORLIQUIDADO == ""

save "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_Extra.dta", replace 


*** Ingreso Solidario ***
import delimited "Data\DPS\BD PROGRAMAS\Ingreso Solidario\Base Datos Bogota Anonimizada IS.txt", stringcols(_all) clear

rename (ańo secuencia_reg sexo focalizador puntaje_sisben ciclo valor_programado valor_cobrado fecha_enviado direccion localidad barrio) (AŃO SECUENCIA_REG SEXO FOCALIZADOR PUNTAJE_SISBEN CICLO VALOR_PROGRAMADO VALOR_COBRADO FECHA_ENVIADO DIRECCION LOCALIDAD BARRIO)

gen COBRADO = "SI" if VALOR_PROGRAMADO == VALOR_COBRADO
replace COBRADO = "NO" if COBRADO == ""

gen PROGRAMA = "Ingreso Solidario"

save "Data\DPS\BD PROGRAMAS\Ingreso Solidario\IS2020_2023.dta", replace 

local variables AŃO SECUENCIA_REG SEXO FOCALIZADOR PUNTAJE_SISBEN CICLO VALOR_PROGRAMADO VALOR_COBRADO FECHA_ENVIADO DIRECCION LOCALIDAD BARRIO

foreach var of local variables {
    codebook `var'
}

tab FOCALIZADOR if BARRIO == "NULL", m
/*
                          FOCALIZADOR |      Freq.     Percent        Cum.
--------------------------------------+-----------------------------------
                    Fuerzas Militares |    178,057       99.93       99.93
                    Maestra de Sisben |        126        0.07      100.00
--------------------------------------+-----------------------------------
                                Total |    178,183      100.00
*/

tab COBRADO
/*
    COBRADO |      Freq.     Percent        Cum.
------------+-----------------------------------
         NO |  1,348,750       13.76       13.76
         SI |  8,454,473       86.24      100.00
------------+-----------------------------------
      Total |  9,803,223      100.00
*/

duplicates report SECUENCIA_REG CICLO FECHA_ENVIADO
* a nivel de SECUENCIA_REG CICLO se encuentra que existen en el caso de transacciones incompletas, estos se vuelven a realizar, por lo cual, se puede identificar estas transacciones (intentos de) a través de la fecha correspondiente.


*** Jóvenes en Acción ***
import excel "Data\DPS\BD PROGRAMAS\Jóvenes en acción\ReporteJeALiquidaciones2018-2023Bogota.xlsx", firstrow allstring clear

gen PROGRAMA = "Jóvenes en Acción"

save "Data\DPS\BD PROGRAMAS\Jóvenes en acción\JeA_2018_2023.dta", replace 

local variables VIGENCIA CODIGO_BENEFICIARIO SEXO_BENEFICIARIO FOCALIZADOR PUNTAJE_SISBEN CICLO_PAGO VALOR_PROGRAMADO COBRADO FECHA_COBRO DIRECCION LOCALIDAD_JEA BARRIO PROGRAMA

foreach var of local variables {
    codebook `var'
}

tab FOCALIZADOR if BARRIO == "NULL", m


tab COBRADO
/*
    COBRADO |      Freq.     Percent        Cum.
------------+-----------------------------------
         NO |  1,348,750       13.76       13.76
         SI |  8,454,473       86.24      100.00
------------+-----------------------------------
      Total |  9,803,223      100.00
*/

duplicates report CODIGO_BENEFICIARIO CICLO_PAGO 
duplicates report CODIGO_BENEFICIARIO CICLO_PAGO VIGENCIA
* Cada fila es una "transacción", pero hubo transacciones a una misma persona en el mismo día, a priorí debería colapsarse esta base a nivel de beneficiario día estado. 


*** Append ***

clear all
* Cargar las bases de datos
append using "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2020.dta"
append using "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2021.dta"
append using "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2022.dta"
append using "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2023.dta"

* Guardar la base de datos resultante
save "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2020_2023.dta", replace


clear all
* Cargar las bases de datos
append using "Data\DPS\BD PROGRAMAS\Devolución del IVA\Devolución_del_IVA_2020.dta"
append using "Data\DPS\BD PROGRAMAS\Devolución del IVA\Devolución_del_IVA_2021&2022.dta"
* Guardar la base de datos resultante
save "Data\DPS\BD PROGRAMAS\Devolución del IVA\Devolución_del_IVA_2020&2022.dta"



clear all
foreach i in Extra 2018 2019 2020 2021 2022 2023 {
	append using "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_`i'.dta"
	}
save "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_18_23&extra.dta", replace


*save "Data\DPS\BD PROGRAMAS\Ingreso Solidario\IS2020_2023.dta", replace 
*save "Data\DPS\BD PROGRAMAS\Jóvenes en acción\JeA_2018_2023.dta", replace 












** Exportar a excel Datos agregados **


**# Bookmark #1
use "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2020_2023.dta", clear

gen one = 1  
destring VIGENCIA CICLODEPAGO VALORPROGRAMADO, replace 
collapse (sum) one VALORPROGRAMADO, by(PROGRAMA VIGENCIA CICLODEPAGO SEXOBENEFICIARIO FUENTEINSCRIPCION PUNTAJE_SISBEN CATEGORIA_NIVEL_SISBENIV BARRIO SEXO FECHADECOBRO COBRADO)

export excel "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_Collapse.xlsx", sheet("ColMayor") firstrow(variables) replace

clear all

use "Data\DPS\BD PROGRAMAS\Devolución del IVA\Devolución_del_IVA_2020.dta", clear

gen one = 1   
destring VIGENCIA PUNTAJE_SISBEN3 VALOR_PROGRAMADO, replace 
collapse (sum) one VALOR_PROGRAMADO, by(PROGRAMA VIGENCIA CICLO_PAGO SEXO_BENEFICIARIO FOCALIZADOR PUNTAJE_SISBEN3 PUNTAJE_SISBEN4 BARRIO FECHA_COBRO COBRADO)

export excel "Data\DPS\BD PROGRAMAS\Devolución del IVA\DIVA.xlsx", sheet("D_IVA20") replace


use "Data\DPS\BD PROGRAMAS\Devolución del IVA\Devolución_del_IVA_2021&2022.dta", clear

gen one = 1   
destring VIGENCIA PUNTAJE_SISBEN3 VALOR_PROGRAMADO, replace 
collapse (sum) one VALOR_PROGRAMADO, by(PROGRAMA VIGENCIA CICLO_PAGO SEXO_BENEFICIARIO FOCALIZADOR PUNTAJE_SISBEN3 PUNTAJE_SISBEN4 BARRIO FECHA_COBRO COBRADO)

export excel using "Data\DPS\BD PROGRAMAS\Devolución del IVA\DIVA.xlsx", sheet("D_IVA21&22") sheetmodify firstrow(variables)


clear all
foreach i in Extra 2018 2019 2020 2021 2022 2023 {
	append using "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_`i'.dta"
	}

gen one = 1   
destring VALORLIQUIDADO, replace 
collapse (sum) one VALORLIQUIDADO, by(PROGRAMA VIGENCIA NRO_PAGO SEXOTITULAR FOCALIZADOR PUNTAJESISBEN BARRIO FECHACOBRO COBRADO)

save "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_18_23.dta", replace 


use "Data\DPS\BD PROGRAMAS\Jóvenes en acción\JeA_2018_2023.dta", clear
gen one = 1   
destring VIGENCIA VALOR_PROGRAMADO, replace 
collapse (sum) one VALOR_PROGRAMADO, by(PROGRAMA VIGENCIA CICLO_PAGO SEXO_BENEFICIARIO FOCALIZADOR PUNTAJE_SISBEN BARRIO FECHA_COBRO COBRADO)
save "Data\DPS\BD PROGRAMAS\Jóvenes en acción\JeA.dta", replace 






** Preparación para cruce con los datos de lotes (georeferenciados)- a través de dirección **

use "Data\DPS\BD PROGRAMAS\Ingreso Solidario\IS2020_2023.dta", clear 
collapse (first) AŃO ,by(LOCALIDAD BARRIO DIRECCION)
drop AŃO
order LOCALIDAD BARRIO DIRECCION
save "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/IS_dir", replace

use "Data\DPS\BD PROGRAMAS\Jóvenes en acción\JeA_2018_2023.dta", clear 
collapse (first) VIGENCIA ,by(LOCALIDAD BARRIO DIRECCION)
drop VIGENCIA
order LOCALIDAD BARRIO DIRECCION
rename LOCALIDAD_JEA LOCALIDAD
save "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/JeA_dir", replace

use "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2020_2023.dta", clear
collapse (first) VIGENCIA ,by(LOCALIDAD BARRIO DIRECCION)
drop VIGENCIA
order LOCALIDAD BARRIO DIRECCION
rename LOCALIDADCOMUNA LOCALIDAD
save "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/ColMayor_dir", replace

use "Data\DPS\BD PROGRAMAS\Devolución del IVA\Devolución_del_IVA_2020&2022.dta", clear
collapse (first) VIGENCIA ,by(LOCALIDAD BARRIO DIRECCION)
drop VIGENCIA
order LOCALIDAD BARRIO DIRECCION
save "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DIva_dir", replace

use "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_18_23&extra.dta", clear
collapse (first) VIGENCIA ,by(LOCALIDAD BARRIO DIRECCION)
drop VIGENCIA
order LOCALIDAD BARRIO DIRECCION
save "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/FAcc_dir", replace


clear all 
append using "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/FAcc_dir" 
append using "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DIva_dir"
append using "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/ColMayor_dir"
append using "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/JeA_dir"
append using "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/IS_dir"

gen one = 1 
collapse (sum) one ,by(LOCALIDAD BARRIO DIRECCION)

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DPS_dir", replace

**# Bookmark #1
*20240812

import delimited "RUTA_LOCAL/Tesis/Data/Direcciones/final_dps.csv", clear
collapse (first) direccion identificador dirección longitude latitude cod_dane_a dpto_ccdgo mpio_ccdgo mpio_cdpmp clas_ccdgo setr_ccdgo setr_ccnct secr_ccdgo secr_ccnct zu_ccdgo zu_cdivi setu_ccdgo setu_ccnct secu_ccdgo secu_ccnct manz_ccdgo ag_ccdgo dato_anm nombre_upz cod_upz,by(direccion_or)
save "RUTA_LOCAL/Tesis/Data/Direcciones/final_dps.dta", replace 

import delimited "RUTA_LOCAL/Tesis/Data/Direcciones/final_sdis.csv", clear 
save "RUTA_LOCAL/Tesis/Data/Direcciones/final_sdis2.dta", replace 

clear all 
append using "RUTA_LOCAL/Tesis/Data/Direcciones/final_dps.dta"
append using "RUTA_LOCAL/Tesis/Data/Direcciones/final_sdis2.dta"

replace direccion_or = direccion if direccion_or == ""
replace direccion_or = dirección if direccion_or == ""
replace direccion_or = rsh_dir_vivienda if direccion_or == ""

collapse (first) direccion identificador dirección longitude latitude cod_dane_a dpto_ccdgo mpio_ccdgo mpio_cdpmp clas_ccdgo setr_ccdgo setr_ccnct secr_ccdgo secr_ccnct zu_ccdgo zu_cdivi setu_ccdgo setu_ccnct secu_ccdgo secu_ccnct manz_ccdgo ag_ccdgo dato_anm nombre_upz cod_upz,by(direccion_or)

drop if direccion_or == ""
gen id_dir = _n

rename (direccion_or nombre_upz cod_upz) ( DIRECCION_or NOMBRE_UPZ COD_UPZ)
save "RUTA_LOCAL/Tesis/Data/Direcciones/final_DPS&SDIS.dta", replace 

keep direccion_or nombre_upz cod_upz

save "RUTA_LOCAL/Tesis/Data/Direcciones/final_DPS&SDIS_light.dta", replace 




*** Bases de direcciones IDECA & SDIS
import excel "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/Dir_Geo_IDECA_UPZ.xlsx", sheet("Sheet1") firstrow clear
duplicates report DIRECCION_or 

keep DIRECCION_or NOMBRE_UPZ COD_UPZ

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/Dir_Geo_IDECA_UPZ.dta", replace

import excel "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/Dir_NoMrg_UPZ.xlsx", sheet("Sheet1") firstrow clear

duplicates report DIRECCION_or 
duplicates drop DIRECCION_or, force

keep DIRECCION_or NOMBRE_UPZ COD_UPZ

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/Dir_NoMrg_UPZ.dta", replace


import excel "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DPSdir_SDIS_UPZ.xlsx", sheet("Sheet1") firstrow clear

duplicates report DIRECCION_or 
duplicates drop DIRECCION_or, force

keep DIRECCION_or NOMBRE_UPZ COD_UPZ

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DPSdir_SDIS_UPZ.dta", replace


use "RUTA_LOCAL/Tesis/Data/Direcciones/final_sdis_dir.dta", clear 

keep rsh_dir_vivienda nm_upz cod_upz
rename (rsh_dir_vivienda nm_upz cod_upz) (DIRECCION_or NOMBRE_UPZ COD_UPZ)

save "RUTA_LOCAL/Tesis/Data/Direcciones/final_sdis_dir_light.dta", replace 

/*

*** Bases de direcciones
import excel "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/Dir_Geo_IDECA_UPZ.xlsx", sheet("Sheet1") firstrow clear
duplicates report DIRECCION_or 

keep DIRECCION_or NOMBRE_UPZ COD_UPZ

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/Dir_Geo_IDECA_UPZ.dta", replace

import excel "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/Dir_NoMrg_UPZ.xlsx", sheet("Sheet1") firstrow clear

duplicates report DIRECCION_or 
duplicates drop DIRECCION_or, force

keep DIRECCION_or NOMBRE_UPZ COD_UPZ

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/Dir_NoMrg_UPZ.dta", replace


import excel "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DPSdir_SDIS_UPZ.xlsx", sheet("Sheet1") firstrow clear

duplicates report DIRECCION_or 
duplicates drop DIRECCION_or, force

keep DIRECCION_or NOMBRE_UPZ COD_UPZ

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DPSdir_SDIS_UPZ.dta", replace


*/



clear all 
use "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DPSdir_SDIS_UPZ.dta", clear

merge m:1 DIRECCION_or using "RUTA_LOCAL/Tesis/Data/Direcciones/final_DPS&SDIS_light.dta", gen(mrg_3) update

merge m:1 DIRECCION_or using "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/Dir_NoMrg_UPZ.dta", gen(mrg_2) update

merge m:1 DIRECCION_or using "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/Dir_Geo_IDECA_UPZ.dta", gen(mrg_1) update

merge m:1 DIRECCION_or using "RUTA_LOCAL/Tesis/Data/Direcciones/final_sdis_dir_light.dta", gen(mrg_0) update



replace DIRECCION_or = ustrtrim(DIRECCION_or)
duplicates drop DIRECCION_or, force

*drop if DIRECCION_or == ""
drop mrg_0 mrg_1 mrg_2 mrg_3
save "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DPSdir_UPZ_ALL.dta", replace





/*
*** Diccionario (dirección - barrio) para hacer cruces intra bases ***
* esto es una alternativa para no tener que georeferenciar todo, y el producto final será el barrido de direcciones a emparejar con los lotes *


use "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2020_2023.dta", clear 

gen one = 1 
collapse (sum) one, by(DIRECCION BARRIO)

duplicates report DIRECCION
bys DIRECCION: gen cont = _n

sum cont
local max = r(max)
forval i = 1/`max' {
    gen Bar_IVA_`i' = BARRIO if cont == `i'
	gsort DIRECCION -Bar_IVA_`i'
	by DIRECCION: replace Bar_IVA_`i' = Bar_IVA_`i'[_n-1] if missing(Bar_IVA_`i') & _n > 1
}

drop BARRIO 

collapse (sum) one (first)  Bar_IVA_1 - Bar_IVA_`max', by(DIRECCION)


save "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\DicDir_ColMayor.dta", replace 


use "Data\DPS\BD PROGRAMAS\Devolución del IVA\Devolución_del_IVA_2020&2022.dta", clear

gen one = 1 
collapse (sum) one, by(DIRECCION BARRIO)

duplicates report DIRECCION
bys DIRECCION: gen cont = _n

sum cont
local max = r(max)
forval i = 1/`max' {
    gen Bar_IVA_`i' = BARRIO if cont == `i'
	gsort DIRECCION -Bar_IVA_`i'
	by DIRECCION: replace Bar_IVA_`i' = Bar_IVA_`i'[_n-1] if missing(Bar_IVA_`i') & _n > 1
}

drop BARRIO 

collapse (sum) one (first)  Bar_IVA_1 - Bar_IVA_`max', by(DIRECCION)

save "Data\DPS\BD PROGRAMAS\Devolución del IVA\DicDir_D_IVA.dta", replace 



clear all 
foreach i in Extra 2018 2019 2020 2021 2022 2023 {
	append using "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_`i'.dta"
	}

gen one = 1 
collapse (sum) one, by(DIRECCION BARRIO)

duplicates report DIRECCION
bys DIRECCION: gen cont = _n

sum cont
local max = r(max)
forval i = 1/`max' {
    gen Bar_FA_`i' = BARRIO if cont == `i'
	gsort DIRECCION -Bar_FA_`i'
	by DIRECCION: replace Bar_FA_`i' = Bar_FA_`i'[_n-1] if missing(Bar_FA_`i') & _n > 1
}

drop BARRIO 
replace DIRECCION = subinstr(regexr(DIRECCION, " +", " "), "  ", ".", .)

collapse (sum) one (first) Bar_FA_1 - Bar_FA_`max', by(DIRECCION)

*egen max_length = max(length(DIRECCION))
*display max_length

gen DIRECCION_2 = ustrtrim(DIRECCION)
drop DIRECCION
rename DIRECCION_2 DIRECCION

save "Data\DPS\BD PROGRAMAS\Familias en Acción\DicDir_FAccion.dta", replace


use "Data\DPS\BD PROGRAMAS\Ingreso Solidario\IS2020_2023.dta", clear 

gen one = 1 
collapse (sum) one, by(DIRECCION BARRIO)

duplicates report DIRECCION
bys DIRECCION: gen cont = _n

sum cont
local max = r(max)
forval i = 1/`max' {
    gen Bar_IS_`i' = BARRIO if cont == `i'
	gsort DIRECCION -Bar_IS_`i'
	by DIRECCION: replace Bar_IS_`i' = Bar_IS_`i'[_n-1] if missing(Bar_IS_`i') & _n > 1
}

drop BARRIO 

collapse (sum) one (first) Bar_IS_1 - Bar_IS_`max', by(DIRECCION)

save "Data\DPS\BD PROGRAMAS\Ingreso Solidario\DicDir_IS.dta", replace



use "Data\DPS\BD PROGRAMAS\Jóvenes en acción\JeA_2018_2023.dta", clear 

gen one = 1 
collapse (sum) one, by(DIRECCION BARRIO)

duplicates report DIRECCION
bys DIRECCION: gen cont = _n

sum cont
local max = r(max)
forval i = 1/`max' {
    gen Bar_JeA_`i' = BARRIO if cont == `i'
	gsort DIRECCION -Bar_JeA_`i'
	by DIRECCION: replace Bar_JeA_`i' = Bar_JeA_`i'[_n-1] if missing(Bar_JeA_`i') & _n > 1
}

drop BARRIO 

collapse (sum) one (first) Bar_JeA_1 - Bar_JeA_`max', by(DIRECCION)

save "Data\DPS\BD PROGRAMAS\Jóvenes en acción\DicDir_JeA.dta", replace 
*/

clear all
use "Data\DPS\BD PROGRAMAS\Ingreso Solidario\DicDir_IS.dta", clear
merge 1:1 DIRECCION using "Data\DPS\BD PROGRAMAS\Jóvenes en acción\DicDir_JeA.dta", gen(mrg_JeA)
merge 1:1 DIRECCION using "Data\DPS\BD PROGRAMAS\Devolución del IVA\DicDir_D_IVA.dta", gen(mrg_D_IVA)
merge 1:1 DIRECCION using "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\DicDir_ColMayor.dta", gen(mrg_CM)
merge 1:1 DIRECCION using "Data\DPS\BD PROGRAMAS\Familias en Acción\DicDir_FAccion.dta", gen(mrg_FA)

save "RUTA_LOCAL/Tesis/Data/DPS/DicDir_DPS"

use "RUTA_LOCAL/Tesis/Data/DPS/DicDir_DPS", clear
 

order DIRECCION one Bar_IS_1 Bar_IS_2 Bar_IS_3 Bar_IS_4 Bar_IS_5 Bar_IS_6 Bar_IS_7 Bar_IS_8 Bar_JeA_1 Bar_JeA_2 Bar_JeA_3 Bar_JeA_4 Bar_JeA_5 Bar_JeA_6 Bar_JeA_7 Bar_JeA_8 Bar_JeA_9 Bar_JeA_10 Bar_JeA_11 Bar_JeA_12 Bar_JeA_13 Bar_JeA_14 Bar_JeA_15 Bar_JeA_16 Bar_JeA_17 Bar_JeA_18 Bar_JeA_19 Bar_JeA_20 Bar_JeA_21 Bar_JeA_22 Bar_JeA_23 Bar_JeA_24 Bar_JeA_25 Bar_JeA_26 Bar_JeA_27 Bar_JeA_28 Bar_JeA_29 Bar_JeA_30 Bar_JeA_31 Bar_JeA_32 Bar_JeA_33 Bar_IVA_1 Bar_IVA_2 Bar_IVA_3 Bar_IVA_4 Bar_IVA_5 Bar_IVA_6 Bar_IVA_7 Bar_IVA_8 Bar_IVA_9 Bar_IVA_10  Bar_FA_1 Bar_FA_2 Bar_FA_3 Bar_FA_4 Bar_FA_5 Bar_FA_6 Bar_FA_7 Bar_FA_8 Bar_FA_9 Bar_FA_10 Bar_FA_11 Bar_FA_12 Bar_FA_13 Bar_FA_14 Bar_FA_15 Bar_FA_16 Bar_FA_17 Bar_FA_18 Bar_FA_19 Bar_FA_20 Bar_FA_21 Bar_FA_22 Bar_FA_23 Bar_FA_24 Bar_FA_25 Bar_FA_26 Bar_FA_27 Bar_FA_28 Bar_FA_29 Bar_FA_30 Bar_FA_31 Bar_FA_32 Bar_FA_33 Bar_FA_34 Bar_FA_35 Bar_FA_36 Bar_FA_37 Bar_FA_38 Bar_FA_39 Bar_FA_40 Bar_FA_41 Bar_FA_42 Bar_FA_43 Bar_FA_44 Bar_FA_45 Bar_FA_46 mrg_JeA mrg_CM mrg_D_IVA mrg_FA

egen Concat = concat(Bar_IS_1-Bar_FA_46), punct(",")

forvalues i = 1/10 {
    replace Concat = subinstr(Concat, ",,", ",", .)
}

gen EsComa = substr(Concat, 1, 1) == ","
replace Concat = substr(Concat, 2, .) if EsComa


gen EsComa2 = substr(Concat, -1, 1) == ","
replace Concat = substr(Concat, 1, strlen(Concat) - 1) if EsComa2

drop Bar_IS_1 Bar_IS_2 Bar_IS_3 Bar_IS_4 Bar_IS_5 Bar_IS_6 Bar_IS_7 Bar_IS_8 Bar_JeA_1 Bar_JeA_2 Bar_JeA_3 Bar_JeA_4 Bar_JeA_5 Bar_JeA_6 Bar_JeA_7 Bar_JeA_8 Bar_JeA_9 Bar_JeA_10 Bar_JeA_11 Bar_JeA_12 Bar_JeA_13 Bar_JeA_14 Bar_JeA_15 Bar_JeA_16 Bar_JeA_17 Bar_JeA_18 Bar_JeA_19 Bar_JeA_20 Bar_JeA_21 Bar_JeA_22 Bar_JeA_23 Bar_JeA_24 Bar_JeA_25 Bar_JeA_26 Bar_JeA_27 Bar_JeA_28 Bar_JeA_29 Bar_JeA_30 Bar_JeA_31 Bar_JeA_32 Bar_JeA_33 Bar_IVA_1 Bar_IVA_2 Bar_IVA_3 Bar_IVA_4 Bar_IVA_5 Bar_IVA_6 Bar_IVA_7 Bar_IVA_8 Bar_IVA_9 Bar_IVA_10 Bar_FA_1 Bar_FA_2 Bar_FA_3 Bar_FA_4 Bar_FA_5 Bar_FA_6 Bar_FA_7 Bar_FA_8 Bar_FA_9 Bar_FA_10 Bar_FA_11 Bar_FA_12 Bar_FA_13 Bar_FA_14 Bar_FA_15 Bar_FA_16 Bar_FA_17 Bar_FA_18 Bar_FA_19 Bar_FA_20 Bar_FA_21 Bar_FA_22 Bar_FA_23 Bar_FA_24 Bar_FA_25 Bar_FA_26 Bar_FA_27 Bar_FA_28 Bar_FA_29 Bar_FA_30 Bar_FA_31 Bar_FA_32 Bar_FA_33 Bar_FA_34 Bar_FA_35 Bar_FA_36 Bar_FA_37 Bar_FA_38 Bar_FA_39 Bar_FA_40 Bar_FA_41 Bar_FA_42 Bar_FA_43 Bar_FA_44 Bar_FA_45 Bar_FA_46 mrg_JeA mrg_CM mrg_D_IVA mrg_FA EsComa EsComa2
split Concat , p(",")

save "RUTA_LOCAL/Tesis/Data/DPS/DicDir_DPS", replace


*** Collapse para estadísticas descriptivas del contexto ***
use "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2020_2023.dta", clear

destring VALORPROGRAMADO, replace

replace FECHADECOBRO = "05/23/2022" if FECHADECOBRO == "23/05/2022 4:07:00 a. m."

gen Fecha = date(FECHADECOBRO, "MDY")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

keep if COBRADO == "SI"

gen one = 1 

collapse (sum) one VALORPROGRAMADO, by(year month day SEXOBENEFICIARIO)

drop if year == .

save "Data\DPS\DPS Collapse\CM.dta", replace

use "Data\DPS\BD PROGRAMAS\Devolución del IVA\Devolución_del_IVA_2020&2022.dta",  clear

destring VALOR_PROGRAMADO, replace

gen Fecha = date(FECHA_COBRO, "DMY")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

keep if COBRADO == "SI"

gen one = 1 

rename SEXO_BENEFICIARIO SEXOBENEFICIARIO
replace SEXOBENEFICIARIO = "HOMBRE" if SEXOBENEFICIARIO == "M"
replace SEXOBENEFICIARIO = "MUJER" if SEXOBENEFICIARIO == "F"

collapse (sum) one VALOR_PROGRAMADO, by(year month day SEXOBENEFICIARIO)

drop if year == .

save "Data\DPS\DPS Collapse\IVA.dta", replace


use "Data\DPS\BD PROGRAMAS\Jóvenes en acción\JeA_2018_2023.dta", clear 

destring VALOR_PROGRAMADO, replace

replace FECHA_COBRO = "" if FECHA_COBRO == " "
tab FECHA_COBRO if FECHA_COBRO == "", m
gen Fecha = date(FECHA_COBRO, "MDY")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

keep if COBRADO == "SI"

gen one = 1 

rename SEXO_BENEFICIARIO SEXOBENEFICIARIO
replace SEXOBENEFICIARIO = "HOMBRE" if SEXOBENEFICIARIO == "MASCULINO"
replace SEXOBENEFICIARIO = "MUJER" if SEXOBENEFICIARIO == "FEMENINO"

collapse (sum) one VALOR_PROGRAMADO, by(year month day SEXOBENEFICIARIO)

drop if year == .

save "Data\DPS\DPS Collapse\JA.dta", replace


use "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_18_23&extra.dta", clear 

rename VALORLIQUIDADO VALOR_PROGRAMADO
destring VALOR_PROGRAMADO, replace

rename FECHACOBRO FECHA_COBRO
replace FECHA_COBRO = "" if FECHA_COBRO == " "
tab FECHA_COBRO if FECHA_COBRO == "", m
gen Fecha = date(FECHA_COBRO, "DMY")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

keep if COBRADO == "SI"

drop SEXOBENEFICIARIO
rename SEXOTITULAR SEXOBENEFICIARIO
replace SEXOBENEFICIARIO = "HOMBRE" if SEXOBENEFICIARIO == "M" | SEXOBENEFICIARIO == "H" 
replace SEXOBENEFICIARIO = "MUJER" if SEXOBENEFICIARIO == "F"

gen one = 1 

collapse (sum) one VALOR_PROGRAMADO, by(year month day SEXOBENEFICIARIO)

drop if year == .

save "Data\DPS\DPS Collapse\FA.dta", replace


use "Data\DPS\BD PROGRAMAS\Ingreso Solidario\IS2020_2023.dta", clear 

destring VALOR_PROGRAMADO, replace

rename FECHA_ENVIADO FECHA_COBRO
replace FECHA_COBRO = "" if FECHA_COBRO == " "
tab FECHA_COBRO if FECHA_COBRO == "", m
gen Fecha = date(FECHA_COBRO, "YMD")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

keep if COBRADO == "SI"

gen one = 1 

rename SEXO SEXOBENEFICIARIO

collapse (sum) one VALOR_PROGRAMADO, by(year month day SEXOBENEFICIARIO)

drop if year == .

save "Data\DPS\DPS Collapse\IS.dta", replace




*** Consolidado de programas para regresiones:  ***
**# Bookmark #1
**# Bookmark #2
**# Bookmark #1
*CM
cd "RUTA_LOCAL/Tesis/"

use "Data\DPS\BD PROGRAMAS\Colombia Mayor\Seguimientoymonitoreo\ColMayor_2020_2023.dta", clear 

rename DIRECCION DIRECCION_or
replace DIRECCION_or = ustrtrim(DIRECCION_or)

merge m:1 DIRECCION_or using "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DPSdir_UPZ_ALL.dta", gen(mrg1)

preserve
keep if mrg1 == 1 | COD_UPZ == ""
save "RUTA_LOCAL/Tesis/Data/DPS/Unmatched/Unmatched_ColMayor_2020_2023.dta", replace
restore


drop if mrg1 == 2
drop mrg1 LOCALIDAD  

rename VALORPROGRAMADO VALOR_PROGRAMADO
destring VALOR_PROGRAMADO, replace
replace FECHADECOBRO = "05/23/2022" if FECHADECOBRO == "23/05/2022 4:07:00 a. m."

gen Fecha = date(FECHADECOBRO, "MDY")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

drop if COD_UPZ == ""
drop if year == .

gen one = 1 

rename (PUNTAJE_SISBEN CATEGORIA_NIVEL_SISBENIV CICLODEPAGO) (grupo_sisben clasificacion_sisben ciclo)

collapse (sum) one VALOR_PROGRAMADO, by( NOMBRE_UPZ COD_UPZ Fecha year month day FUENTEINSCRIPCION grupo_sisben clasificacion_sisben ciclo SEXOBENEFICIARIO COBRADO)

order NOMBRE_UPZ COD_UPZ Fecha year month day FUENTEINSCRIPCION grupo_sisben clasificacion_sisben ciclo SEXOBENEFICIARIO COBRADO one VALOR_PROGRAMADO

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/AM_cll.dta", replace

use "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/AM_cll.dta", clear

gen GR = ""
replace GR = "_1" if strpos(clasificacion_sisben, "A") | strpos(clasificacion_sisben, "B")
replace GR = "_2" if strpos(clasificacion_sisben, "C") | strpos(clasificacion_sisben, "D")

destring grupo_sisben, replace

replace GR = "_4" if FUENTEINSCRIPCION == "SISBEN III" & grupo_sisben <= 54.86
replace GR = "_3" if FUENTEINSCRIPCION == "SISBEN III" & grupo_sisben <= 30.56
replace GR = "_5" if GR == ""

gen SEXO = ""
replace SEXO = "_H" if SEXOBENEFICIARIO == "HOMBRE"
replace SEXO = "_M" if SEXOBENEFICIARIO == "MUJER"
replace SEXO = "_N" if SEXOBENEFICIARIO == "NA"

keep if COBRADO == "SI"

rename VALOR_PROGRAMADO Monto

collapse (sum) one Monto, by(COD_UPZ Fecha year month day SEXO GR)

reshape wide one Monto, i(COD_UPZ Fecha year month day SEXO) j(GR) string
reshape wide one_1 Monto_1 one_2 Monto_2 one_3 Monto_3 one_4 Monto_4 one_5 Monto_5, i(COD_UPZ Fecha year month day) j(SEXO) string

recode one_1_H Monto_1_H one_2_H Monto_2_H one_3_H Monto_3_H one_4_H Monto_4_H one_5_H Monto_5_H one_1_M Monto_1_M one_2_M Monto_2_M one_3_M Monto_3_M one_4_M Monto_4_M one_5_M Monto_5_M (mis = 0)

gen Monto_H = Monto_1_H + Monto_2_H + Monto_3_H + Monto_4_H + Monto_5_H 
gen Monto_M = Monto_1_M + Monto_2_M + Monto_3_M + Monto_4_M + Monto_5_M 
gen Monto_1 = Monto_1_H + Monto_1_M
gen Monto_2 = Monto_2_H + Monto_2_M
gen Monto_3 = Monto_3_H + Monto_3_M
gen Monto_4 = Monto_4_H + Monto_4_M
gen Monto_5 = Monto_5_H + Monto_5_M
gen Monto = Monto_H + Monto_M

gen one_H = one_1_H + one_2_H + one_3_H + one_4_H + one_5_H 
gen one_M = one_1_M + one_2_M + one_3_M + one_4_M + one_5_M 
gen one_1 = one_1_H + one_1_M
gen one_2 = one_2_H + one_2_M
gen one_3 = one_3_H + one_3_M
gen one_4 = one_4_H + one_4_M
gen one_5 = one_5_H + one_5_M 
gen one = one_H + one_M

local vars "one_1_H Monto_1_H one_2_H Monto_2_H one_3_H Monto_3_H one_4_H Monto_4_H one_5_H Monto_5_H one_1_M Monto_1_M one_2_M Monto_2_M one_3_M Monto_3_M one_4_M Monto_4_M one_5_M Monto_5_M Monto_H Monto_M Monto_1 Monto_2 Monto_3 Monto_4 Monto_5 Monto one_H one_M one_1 one_2 one_3 one_4 one_5 one"

* Iterar sobre cada variable y agregar el prefijo
foreach var of local vars {
    rename `var' CM_`var'
}

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/CM_cll_final.dta", replace


*****

use "Data\DPS\BD PROGRAMAS\Devolución del IVA\Devolución_del_IVA_2020&2022.dta", clear

rename DIRECCION DIRECCION_or
replace DIRECCION_or = ustrtrim(DIRECCION_or)

merge m:1 DIRECCION_or using "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DPSdir_UPZ_ALL.dta", gen(mrg1)

preserve
keep if mrg1 == 1 | COD_UPZ == ""
save "RUTA_LOCAL/Tesis/Data/DPS/Unmatched/Unmatched_Devolución_del_IVA_2020&2022.dta", replace
restore

drop if mrg1 == 2
drop mrg1 LOCALIDAD  

destring VALOR_PROGRAMADO, replace

gen Fecha = date(FECHA_COBRO, "DMY")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

rename SEXO_BENEFICIARIO SEXOBENEFICIARIO
replace SEXOBENEFICIARIO = "HOMBRE" if SEXOBENEFICIARIO == "M"
replace SEXOBENEFICIARIO = "MUJER" if SEXOBENEFICIARIO == "F"

drop if COD_UPZ == ""
drop if year == .

gen one = 1 

rename (FOCALIZADOR PUNTAJE_SISBEN3 PUNTAJE_SISBEN4 CICLO_PAGO) (FUENTEINSCRIPCION grupo_sisben clasificacion_sisben ciclo)

collapse (sum) one VALOR_PROGRAMADO, by( NOMBRE_UPZ COD_UPZ Fecha year month day FUENTEINSCRIPCION grupo_sisben clasificacion_sisben ciclo SEXOBENEFICIARIO COBRADO)

order NOMBRE_UPZ COD_UPZ Fecha year month day FUENTEINSCRIPCION grupo_sisben clasificacion_sisben ciclo SEXOBENEFICIARIO COBRADO one VALOR_PROGRAMADO

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/IVA_cllp.dta", replace 


use "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/IVA_cllp.dta", clear

gen GR = ""
replace GR = "_1" if strpos(clasificacion_sisben, "A") | strpos(clasificacion_sisben, "B")
replace GR = "_2" if strpos(clasificacion_sisben, "C") | strpos(clasificacion_sisben, "D")

destring grupo_sisben, replace

replace GR = "_4" if grupo_sisben <= 54.86
replace GR = "_3" if grupo_sisben <= 30.56
replace GR = "_5" if GR == ""

gen SEXO = ""
replace SEXO = "_H" if SEXOBENEFICIARIO == "HOMBRE"
replace SEXO = "_M" if SEXOBENEFICIARIO == "MUJER"
replace SEXO = "_N" if SEXOBENEFICIARIO == "NA"

keep if COBRADO == "SI"

rename VALOR_PROGRAMADO Monto

collapse (sum) one Monto, by(COD_UPZ Fecha year month day SEXO GR)

reshape wide one Monto, i(COD_UPZ Fecha year month day SEXO) j(GR) string
reshape wide one_1 Monto_1 one_2 Monto_2 one_3 Monto_3 one_4 Monto_4 one_5 Monto_5, i(COD_UPZ Fecha year month day) j(SEXO) string

recode one_1_H Monto_1_H one_2_H Monto_2_H one_3_H Monto_3_H one_4_H Monto_4_H one_5_H Monto_5_H one_1_M Monto_1_M one_2_M Monto_2_M one_3_M Monto_3_M one_4_M Monto_4_M one_5_M Monto_5_M (mis = 0)

gen Monto_H = Monto_1_H + Monto_2_H + Monto_3_H + Monto_4_H + Monto_5_H 
gen Monto_M = Monto_1_M + Monto_2_M + Monto_3_M + Monto_4_M + Monto_5_M 
gen Monto_1 = Monto_1_H + Monto_1_M
gen Monto_2 = Monto_2_H + Monto_2_M
gen Monto_3 = Monto_3_H + Monto_3_M
gen Monto_4 = Monto_4_H + Monto_4_M
gen Monto_5 = Monto_5_H + Monto_5_M
gen Monto = Monto_H + Monto_M

gen one_H = one_1_H + one_2_H + one_3_H + one_4_H + one_5_H 
gen one_M = one_1_M + one_2_M + one_3_M + one_4_M + one_5_M 
gen one_1 = one_1_H + one_1_M
gen one_2 = one_2_H + one_2_M
gen one_3 = one_3_H + one_3_M
gen one_4 = one_4_H + one_4_M
gen one_5 = one_5_H + one_5_M 
gen one = one_H + one_M

local vars "one_1_H Monto_1_H one_2_H Monto_2_H one_3_H Monto_3_H one_4_H Monto_4_H one_5_H Monto_5_H one_1_M Monto_1_M one_2_M Monto_2_M one_3_M Monto_3_M one_4_M Monto_4_M one_5_M Monto_5_M Monto_H Monto_M Monto_1 Monto_2 Monto_3 Monto_4 Monto_5 Monto one_H one_M one_1 one_2 one_3 one_4 one_5 one"

* Iterar sobre cada variable y agregar el prefijo
foreach var of local vars {
    rename `var' IVA_`var'
}

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/IVA_cll_final.dta", replace


*****

use "Data\DPS\BD PROGRAMAS\Familias en Acción\FAccion_18_23&extra.dta", clear 

gen DIRECCION2 = ustrtrim(DIRECCION)
drop DIRECCION
rename DIRECCION2 DIRECCION
desc DIRECCION

rename DIRECCION DIRECCION_or
merge m:1 DIRECCION_or using "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DPSdir_UPZ_ALL.dta", gen(mrg1)

preserve
keep if mrg1 == 1 | COD_UPZ == ""
save "RUTA_LOCAL/Tesis/Data/DPS/Unmatched/Unmatched_FAccion_18_23&extra.dta", replace
restore


drop if mrg1 == 2
drop mrg1 LOCALIDAD  

rename VALORLIQUIDADO VALOR_PROGRAMADO
destring VALOR_PROGRAMADO, replace

rename FECHACOBRO FECHA_COBRO
replace FECHA_COBRO = "" if FECHA_COBRO == " "
tab FECHA_COBRO if FECHA_COBRO == "", m
gen Fecha = date(FECHA_COBRO, "DMY")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

drop SEXOBENEFICIARIO
rename SEXOTITULAR SEXOBENEFICIARIO
replace SEXOBENEFICIARIO = "HOMBRE" if SEXOBENEFICIARIO == "M" | SEXOBENEFICIARIO == "H" 
replace SEXOBENEFICIARIO = "MUJER" if SEXOBENEFICIARIO == "F"

gen one = 1 

drop if COD_UPZ == ""
drop if year == .

rename (FOCALIZADOR PUNTAJESISBEN NRO_PAGO) (FUENTEINSCRIPCION clasificacion_sisben ciclo)

collapse (sum) one VALOR_PROGRAMADO, by( NOMBRE_UPZ COD_UPZ Fecha year month day FUENTEINSCRIPCION clasificacion_sisben ciclo SEXOBENEFICIARIO COBRADO)

order NOMBRE_UPZ COD_UPZ Fecha year month day FUENTEINSCRIPCION clasificacion_sisben ciclo SEXOBENEFICIARIO COBRADO one VALOR_PROGRAMADO

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/FA_cllp.dta", replace


**# Bookmark #2
use "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/FA_cllp.dta", clear

gen GR = ""
replace GR = "_1" if strpos(clasificacion_sisben, "A") | strpos(clasificacion_sisben, "B")
replace GR = "_2" if strpos(clasificacion_sisben, "C") | strpos(clasificacion_sisben, "D")

replace clasificacion_sisben = "" if GR != ""
replace clasificacion_sisben = subinstr(clasificacion_sisben, ",", ".", .)
destring clasificacion_sisben, replace

replace GR = "_4" if clasificacion_sisben <= 54.86
replace GR = "_3" if clasificacion_sisben <= 30.56
replace GR = "_5" if GR == ""

gen SEXO = ""
replace SEXO = "_H" if SEXOBENEFICIARIO == "HOMBRE"
replace SEXO = "_M" if SEXOBENEFICIARIO == "MUJER"
replace SEXO = "_N" if SEXOBENEFICIARIO == "NA"

keep if COBRADO == "SI"

rename VALOR_PROGRAMADO Monto

collapse (sum) one Monto, by(COD_UPZ Fecha year month day SEXO GR)

reshape wide one Monto, i(COD_UPZ Fecha year month day SEXO) j(GR) string
reshape wide one_1 Monto_1 one_3 Monto_3 one_4 Monto_4 one_5 Monto_5, i(COD_UPZ Fecha year month day) j(SEXO) string

recode one_1_H Monto_1_H one_3_H Monto_3_H one_4_H Monto_4_H one_5_H Monto_5_H one_1_M Monto_1_M one_3_M Monto_3_M one_4_M Monto_4_M one_5_M Monto_5_M (mis = 0)

gen Monto_H = Monto_1_H + Monto_3_H + Monto_4_H + Monto_5_H 
gen Monto_M = Monto_1_M + Monto_3_M + Monto_4_M + Monto_5_M 
gen Monto_1 = Monto_1_H + Monto_1_M
gen Monto_3 = Monto_3_H + Monto_3_M
gen Monto_4 = Monto_4_H + Monto_4_M
gen Monto_5 = Monto_5_H + Monto_5_M
gen Monto = Monto_H + Monto_M

gen one_H = one_1_H + one_3_H + one_4_H + one_5_H 
gen one_M = one_1_M + one_3_M + one_4_M + one_5_M 
gen one_1 = one_1_H + one_1_M
gen one_3 = one_3_H + one_3_M
gen one_4 = one_4_H + one_4_M
gen one_5 = one_5_H + one_5_M 
gen one = one_H + one_M

local vars "one_1_H Monto_1_H one_3_H Monto_3_H one_4_H Monto_4_H one_5_H Monto_5_H one_1_M Monto_1_M one_3_M Monto_3_M one_4_M Monto_4_M one_5_M Monto_5_M Monto_H Monto_M Monto_1 Monto_3 Monto_4 Monto_5 Monto one_H one_M one_1 one_3 one_4 one_5 one"

* Iterar sobre cada variable y agregar el prefijo
foreach var of local vars {
    rename `var' FA_`var'
}

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/FA_cll_final.dta", replace



*****


use "Data\DPS\BD PROGRAMAS\Ingreso Solidario\IS2020_2023.dta", clear 

rename DIRECCION DIRECCION_or
replace DIRECCION_or = ustrtrim(DIRECCION_or)

merge m:1 DIRECCION_or using "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DPSdir_UPZ_ALL.dta", gen(mrg1)

preserve
keep if mrg1 == 1 | COD_UPZ == ""
save "RUTA_LOCAL/Tesis/Data/DPS/Unmatched/Unmatched_IS2020_2023.dta", replace
restore


drop if mrg1 == 2
drop mrg1 LOCALIDAD  

destring VALOR_PROGRAMADO, replace

rename FECHA_ENVIADO FECHA_COBRO
replace FECHA_COBRO = "" if FECHA_COBRO == " "
tab FECHA_COBRO if FECHA_COBRO == "", m
gen Fecha = date(FECHA_COBRO, "YMD")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

rename SEXO SEXOBENEFICIARIO
gen one = 1 

drop if COD_UPZ == ""
drop if year == .

rename (FOCALIZADOR PUNTAJE_SISBEN CICLO) (FUENTEINSCRIPCION clasificacion_sisben ciclo)

collapse (sum) one VALOR_PROGRAMADO, by( NOMBRE_UPZ COD_UPZ Fecha year month day FUENTEINSCRIPCION clasificacion_sisben ciclo SEXOBENEFICIARIO COBRADO)

order NOMBRE_UPZ COD_UPZ Fecha year month day FUENTEINSCRIPCION clasificacion_sisben ciclo SEXOBENEFICIARIO COBRADO one VALOR_PROGRAMADO

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/IS_cllp.dta", replace


**# Bookmark #3

use "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/IS_cllp.dta", clear

gen GR = ""
replace GR = "_1" if strpos(clasificacion_sisben, "A") | strpos(clasificacion_sisben, "B")
replace GR = "_2" if strpos(clasificacion_sisben, "C") | strpos(clasificacion_sisben, "D")

replace clasificacion_sisben = "" if clasificacion_sisben == "NULL"
destring clasificacion_sisben, replace

replace GR = "_4" if clasificacion_sisben <= 54.86
replace GR = "_3" if clasificacion_sisben <= 30.56
replace GR = "_5" if GR == ""

gen SEXO = ""
replace SEXO = "_H" if SEXOBENEFICIARIO == "HOMBRE"
replace SEXO = "_M" if SEXOBENEFICIARIO == "MUJER"
replace SEXO = "_N" if SEXOBENEFICIARIO == "NA"

keep if COBRADO == "SI"

rename VALOR_PROGRAMADO Monto

collapse (sum) one Monto, by(COD_UPZ Fecha year month day SEXO GR)

reshape wide one Monto, i(COD_UPZ Fecha year month day SEXO) j(GR) string
reshape wide one_3 Monto_3 one_4 Monto_4 one_5 Monto_5, i(COD_UPZ Fecha year month day) j(SEXO) string

recode one_3_H Monto_3_H one_4_H Monto_4_H one_5_H Monto_5_H one_3_M Monto_3_M one_4_M Monto_4_M one_5_M Monto_5_M (mis = 0)

gen Monto_H = Monto_3_H + Monto_4_H + Monto_5_H 
gen Monto_M = Monto_3_M + Monto_4_M + Monto_5_M 
gen Monto_3 = Monto_3_H + Monto_3_M
gen Monto_4 = Monto_4_H + Monto_4_M
gen Monto_5 = Monto_5_H + Monto_5_M
gen Monto = Monto_H + Monto_M

gen one_H = one_3_H + one_4_H + one_5_H 
gen one_M = one_3_M + one_4_M + one_5_M 
gen one_3 = one_3_H + one_3_M
gen one_4 = one_4_H + one_4_M
gen one_5 = one_5_H + one_5_M 
gen one = one_H + one_M

local vars "one_3_H Monto_3_H one_4_H Monto_4_H one_5_H Monto_5_H one_3_M Monto_3_M one_4_M Monto_4_M one_5_M Monto_5_M Monto_H Monto_M Monto_3 Monto_4 Monto_5 Monto one_H one_M one_3 one_4 one_5 one"

* Iterar sobre cada variable y agregar el prefijo
foreach var of local vars {
    rename `var' IS_`var'
}

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/IS_cll_final.dta", replace




*****

use "Data\DPS\BD PROGRAMAS\Jóvenes en acción\JeA_2018_2023.dta", clear 

rename DIRECCION DIRECCION_or
replace DIRECCION_or = ustrtrim(DIRECCION_or)

merge m:1 DIRECCION_or using "RUTA_LOCAL/Tesis/Data/DPS/DPS Direcciones/DPSdir_UPZ_ALL.dta", gen(mrg1)

preserve
keep if mrg1 == 1 | COD_UPZ == ""
save "RUTA_LOCAL/Tesis/Data/DPS/Unmatched/Unmatched_JeA_2018_2023.dta", replace
restore


drop if mrg1 == 2
drop mrg1 LOCALIDAD  

destring VALOR_PROGRAMADO, replace

replace FECHA_COBRO = "" if FECHA_COBRO == " "
tab FECHA_COBRO if FECHA_COBRO == "", m
gen Fecha = date(FECHA_COBRO, "MDY")
format Fecha %td

gen year = year(Fecha)
gen month = month(Fecha)
gen day = day(Fecha)

rename SEXO_BENEFICIARIO SEXOBENEFICIARIO
replace SEXOBENEFICIARIO = "HOMBRE" if SEXOBENEFICIARIO == "MASCULINO"
replace SEXOBENEFICIARIO = "MUJER" if SEXOBENEFICIARIO == "FEMENINO"

drop if COD_UPZ == ""
drop if year == .
gen one = 1 

rename (FOCALIZADOR PUNTAJE_SISBEN CICLO_PAGO) (FUENTEINSCRIPCION clasificacion_sisben ciclo)

collapse (sum) one VALOR_PROGRAMADO, by( NOMBRE_UPZ COD_UPZ Fecha year month day FUENTEINSCRIPCION clasificacion_sisben ciclo SEXOBENEFICIARIO COBRADO)

order NOMBRE_UPZ COD_UPZ Fecha year month day FUENTEINSCRIPCION clasificacion_sisben ciclo SEXOBENEFICIARIO COBRADO one VALOR_PROGRAMADO

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/JA_cllp.dta", replace


use "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/JA_cllp.dta", clear

gen GR = ""
replace GR = "_1" if strpos(clasificacion_sisben, "A") | strpos(clasificacion_sisben, "B")
replace GR = "_2" if strpos(clasificacion_sisben, "C") | strpos(clasificacion_sisben, "D")

replace clasificacion_sisben = "" if GR != ""
destring clasificacion_sisben, replace

replace GR = "_4" if clasificacion_sisben <= 54.86
replace GR = "_3" if clasificacion_sisben <= 30.56
replace GR = "_5" if GR == ""

gen SEXO = ""
replace SEXO = "_H" if SEXOBENEFICIARIO == "HOMBRE"
replace SEXO = "_M" if SEXOBENEFICIARIO == "MUJER"
replace SEXO = "_N" if SEXO == ""
drop if SEXO == "_N"

keep if COBRADO == "SI"

rename VALOR_PROGRAMADO Monto

collapse (sum) one Monto, by(COD_UPZ Fecha year month day SEXO GR)

reshape wide one Monto, i(COD_UPZ Fecha year month day SEXO) j(GR) string
reshape wide one_1 Monto_1 one_2 Monto_2 one_3 Monto_3 one_4 Monto_4 one_5 Monto_5, i(COD_UPZ Fecha year month day) j(SEXO) string

recode one_1_H Monto_1_H one_2_H Monto_2_H one_3_H Monto_3_H one_4_H Monto_4_H one_5_H Monto_5_H one_1_M Monto_1_M one_2_M Monto_2_M one_3_M Monto_3_M one_4_M Monto_4_M one_5_M Monto_5_M (mis = 0)

gen Monto_H = Monto_1_H + Monto_2_H + Monto_3_H + Monto_4_H + Monto_5_H 
gen Monto_M = Monto_1_M + Monto_2_M + Monto_3_M + Monto_4_M + Monto_5_M 
gen Monto_1 = Monto_1_H + Monto_1_M
gen Monto_2 = Monto_2_H + Monto_2_M
gen Monto_3 = Monto_3_H + Monto_3_M
gen Monto_4 = Monto_4_H + Monto_4_M
gen Monto_5 = Monto_5_H + Monto_5_M
gen Monto = Monto_H + Monto_M

gen one_H = one_1_H + one_2_H + one_3_H + one_4_H + one_5_H 
gen one_M = one_1_M + one_2_M + one_3_M + one_4_M + one_5_M 
gen one_1 = one_1_H + one_1_M
gen one_2 = one_2_H + one_2_M
gen one_3 = one_3_H + one_3_M
gen one_4 = one_4_H + one_4_M
gen one_5 = one_5_H + one_5_M 
gen one = one_H + one_M

local vars "one_1_H Monto_1_H one_2_H Monto_2_H one_3_H Monto_3_H one_4_H Monto_4_H one_5_H Monto_5_H one_1_M Monto_1_M one_2_M Monto_2_M one_3_M Monto_3_M one_4_M Monto_4_M one_5_M Monto_5_M Monto_H Monto_M Monto_1 Monto_2 Monto_3 Monto_4 Monto_5 Monto one_H one_M one_1 one_2 one_3 one_4 one_5 one"

* Iterar sobre cada variable y agregar el prefijo
foreach var of local vars {
    rename `var' JA_`var'
}

save "RUTA_LOCAL/Tesis/Data/DPS/DPS Collapse/JA_cll_final.dta", replace



cd "RUTA_LOCAL/Tesis/Data/DPS/Unmatched"

* Cargar la primera base de datos
use "Unmatched_JeA_2018_2023.dta", clear

* Hacer el append de las demás bases de datos
append using "Unmatched_ColMayor_2020_2023.dta"
append using "Unmatched_Devolución_del_IVA_2020&2022.dta"
append using "Unmatched_FAccion_18_23&extra.dta"
append using "Unmatched_IS2020_2023.dta"

duplicates drop DIRECCION_or, force

* Guardar el resultado en un nuevo archivo
save "All_Unmatched.dta", replace






