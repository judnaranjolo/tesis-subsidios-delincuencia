* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198

/**********************************************************************
* DID_MULTIPLEGt (dyn) — Exportar SOLO gráficas nativas
* V1
**********************************************************************/

clear all
set maxvar 20000

use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg3.dta", clear

************************************************************
* 0) Carpeta de salida (figuras)
************************************************************
local figdir "RUTA_LOCAL/EXTERNO/Regs did_multiplegt"
cap mkdir "`figdir'"

************************************************************
* 1) Paquetes necesarios
************************************************************
cap which did_multiplegt
if _rc ssc install did_multiplegt, replace

cap which did_multiplegt_dyn
if _rc ssc install did_multiplegt_dyn, replace

cap which gtools
if _rc ssc install gtools, replace

************************************************************
* 2) Filtro común de periodo (una sola vez)
************************************************************
keep if Periodo <= 2

************************************************************
* 3) Grupos de controles (los relevantes)
************************************************************
global G_PROG ///
    proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves ///
    proporcion_viernes proporcion_sabado proporcion_semM ///
    Monto_TMO_Pob_porc Monto_mujer_porc

global G_CTX ///
    Precipi Nlights TM_p

************************************************************
* 4) Listas
************************************************************
local ylist    "DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p"
local samples  "full tp10k"   // full = sin restricción; tp10k = TP27_PERSO>=10000

************************************************************
* 5) Loop: muestra x outcome -> correr y exportar gráfico nativo
************************************************************
foreach samp of local samples {

    preserve

    * Restricción de muestra adicional (si aplica)
    local tag "FULL"
    if "`samp'"=="tp10k" {
        keep if TP27_PERSO >= 10000
        local tag "UPZ_10k"
    }

    foreach y of local ylist {

        di as txt ">> Estimando did_multiplegt (dyn): y=`y' | muestra=`tag'"

        * Estimación (NOTA: NO usar graph_off si quieres el gráfico nativo)
        did_multiplegt (dyn) ///
            `y' /// Y: outcome
            COD_UPZ_num YW /// G & T: unidad y tiempo (semana)
            MontoTMO_perc, /// D: tratamiento
            effects(7) ///
            placebo(7) ///
            continuous(1) ///
            controls($G_CTX $G_PROG) ///
            weight(TP27_PERSO) ///
            cluster(COD_UPZ_num)

        * Exportar el gráfico que el comando acaba de crear (último gráfico)
        graph export "`figdir'\did_dyn_`y'_`tag'.png", replace width(2600)
        graph export "`figdir'\did_dyn_`y'_`tag'.pdf", replace

        * (Opcional) cerrar gráfico para no llenar memoria gráfica
        graph drop _all
    }

    restore
}












/**********************************************************************
* did_multiplegt (dyn) — Export SOLO GRÁFICAS NATIVAS
* Por (muestra x outcome x set de controles: none/prog/ctx/both)
* continuous(1)
* bootstrap APAGADO
* V2
**********************************************************************/

clear all
set maxvar 20000

use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg3.dta", clear

************************************************************
* 0) Carpeta de salida
************************************************************
local figdir "RUTA_LOCAL/EXTERNO/Regs did_multiplegt"
cap mkdir "`figdir'"

************************************************************
* 1) Dependencias (una vez)
************************************************************
cap which did_multiplegt
if _rc ssc install did_multiplegt, replace
cap which did_multiplegt_dyn
if _rc ssc install did_multiplegt_dyn, replace
cap which gtools
if _rc ssc install gtools, replace

************************************************************
* 2) Filtro común de periodo
************************************************************
keep if Periodo <= 2

************************************************************
* 3) Grupos de controles (los tuyos)
************************************************************
global G_PROG ///
    proporcion_lunes proporcion_martes proporcion_miercoles proporcion_jueves ///
    proporcion_viernes proporcion_sabado proporcion_semM ///
    Monto_TMO_Pob_porc Monto_mujer_porc CM_Monto_perc

global G_CTX ///
    Precipi Nlights TM_p

************************************************************
* 4) Listas
************************************************************
local ylist    "DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p"
local samples  "full tp10k"
local csets    "none prog ctx both"

************************************************************
* 5) Parámetros DID (tu especificación)
************************************************************
local E   7
local P   7
local CPO 1              
local WGT "TP27_PERSO"
local CLU "COD_UPZ_num"

* Bootstrap apagado
local USE_BOOT 0

************************************************************
* 6) Loop: muestra x outcome x controles -> gráfico nativo
************************************************************
foreach samp of local samples {

    preserve

    local samplab "FULL"
    if "`samp'"=="tp10k" {
        keep if TP27_PERSO >= 10000
        local samplab "UPZ_ge_10k"
    }

    foreach y of local ylist {

        foreach cset of local csets {

            * Construir controles
            local X ""
            local csetlab ""
            if "`cset'"=="none" {
                local X ""
                local csetlab "CTRL_NONE"
            }
            if "`cset'"=="prog" {
                local X "$G_PROG"
                local csetlab "CTRL_PROG"
            }
            if "`cset'"=="ctx" {
                local X "$G_CTX"
                local csetlab "CTRL_CTX"
            }
            if "`cset'"=="both" {
                local X "$G_PROG $G_CTX"
                local csetlab "CTRL_BOTH"
            }

            di as txt ">> did_multiplegt dyn | y=`y' | `samplab' | `csetlab'"

            * Correr DID (NO graph_off -> queremos gráfico nativo)
            did_multiplegt (dyn) ///
                `y' ///
                COD_UPZ_num YW ///
                MontoTMO_perc, ///
                effects(`E') ///
                placebo(`P') ///
                continuous(`CPO') ///
                controls(`X') ///
                weight(`WGT') ///
                cluster(`CLU')

            * Exportar el gráfico nativo recién creado
            graph export "`figdir'\didDyn__`y'__`samplab'__`csetlab'__E`E'_P`P'_cont`CPO'.png", replace width(2600)
            graph export "`figdir'\didDyn__`y'__`samplab'__`csetlab'__E`E'_P`P'_cont`CPO'.pdf", replace

            * Limpieza (opcional)
            graph drop _all
        }
    }

    restore
}

di as result "OK: Figuras nativas exportadas en: `figdir'"
