* Archivo histórico para consulta. Requiere datos autorizados, configurar RUTA_LOCAL y revisar dependencias. Ver docs/REPRODUCIBILIDAD.md.
* Retire esta salida solo después de configurar una copia de trabajo.
exit 198


use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg3.dta", replace

cd "RUTA_LOCAL/Tesis/"



**# Bookmark #1


************************************************************
* 0) Carpetas de salida
************************************************************
local outdir "Export\Regresiones"
local figdir "Export\Regresiones\Figuras"

cap mkdir "Export"
cap mkdir "`outdir'"
cap mkdir "`figdir'"

************************************************************
* 1) Paquete estout (esttab)
************************************************************
cap which esttab
if _rc ssc install estout, replace

************************************************************
* 2) Filtro común de periodo (una sola vez)
************************************************************
keep if Periodo <= 2

************************************************************
* 3) Grupos de controles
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
local ylist     "DPro_nh_total_p DVio_nh_total_p DHog_nh_total_p"
local specs     "twfe unittrends proxyiv"
local controls  "none prog ctx both"
local samples   "full tp10k"   // full = sin restricción; tp10k = TP27_PERSO>=10000




************************************************************
* 5) UNA sola regresión para inspección (sin loops)
************************************************************

* Elegir outcome
local y "DPro_nh_total_p"

* Elegir controles (none / prog / ctx / both)
local cset "both"

* Construir vector X según elección
local X ""
if "`cset'"=="prog" local X "$G_PROG"
if "`cset'"=="ctx"  local X "$G_CTX"
if "`cset'"=="both" local X "$G_PROG $G_CTX"

* Si quisieras muestra tp10k descomenta:
* preserve
* keep if TP27_PERSO >= 10000

************************************************************
* Estimar TWFE
************************************************************

xtevent `y' `X' i.loc_num#YM [pweight=TP27_PERSO] , ///
    pol(MontoTMO_perc) pre(2) post(0) ///
    overidpre(5) overidpost(8) ///
    norm(-1) diffavg nocons reghdfe ///
    addabsorb(COD_UPZ_num) ///
    plot

* Si usaste preserve arriba:
* restore







************************************************************
* 5) Loop por muestra x variable dependiente
************************************************************


foreach samp of local samples {

    preserve

    * Restricción de muestra adicional (si aplica)
    if "`samp'"=="tp10k" {
        keep if TP27_PERSO >= 10000
    }

    foreach y of local ylist {

        ************************************************************
        * 5.1) Tags y rutas de salida por (muestra, y)
        ************************************************************
        local tag ""
        if "`samp'"=="full"  local tag "FULL"
        if "`samp'"=="tp10k" local tag "UPZ con ≥10k habs"

        local outtex "`outdir'\`y'_`tag'.tex"
        local outcsv "`outdir'\`y'_`tag'.csv"

        di as txt ">> Export TEX: `outtex'"
        di as txt ">> Export CSV: `outcsv'"

        ************************************************************
        * 5.2) Estimar modelos (12) y guardarlos
        ************************************************************
        estimates clear
        local models  ""
        local mtitles ""

        foreach spec of local specs {

            local speclab ""
            if "`spec'"=="twfe"       local speclab "TWFE"
            if "`spec'"=="unittrends" local speclab "TWFE + Unit Trends"
            if "`spec'"=="proxyiv"    local speclab "Proxy-IV (Single Proxy)"

            foreach cset of local controls {

                local csetlab ""
                if "`cset'"=="none" local csetlab "Sin controles"
                if "`cset'"=="prog" local csetlab "Controles programa"
                if "`cset'"=="ctx"  local csetlab "Controles contexto"
                if "`cset'"=="both" local csetlab "Programa + contexto"

                * Construir vector de controles
                local X ""
                if "`cset'"=="prog" local X "$G_PROG"
                if "`cset'"=="ctx"  local X "$G_CTX"
                if "`cset'"=="both" local X "$G_PROG $G_CTX"

                * Nombre corto del modelo (<=32 chars)
                local mname "m_`spec'_`cset'"

                if "`spec'"=="twfe" {
                    xtevent `y' `X' i.loc_num#YM, ///
                        pol(MontoTMO_perc) pre(2) post(0) ///
                        overidpre(5) overidpost(8) ///
                        norm(-1) diffavg nocons reghdfe ///
                        addabsorb(COD_UPZ_num)
                }

                if "`spec'"=="unittrends" {
                    xtevent `y' `X' i.loc_num#YM i.COD_UPZ_num#c.YW, ///
                        pol(MontoTMO_perc) pre(2) post(0) ///
                        overidpre(5) overidpost(8) ///
                        norm(-1) diffavg nocons reghdfe ///
                        addabsorb(COD_UPZ_num)
                }

                if "`spec'"=="proxyiv" {
                    local Xproxy : list X - TM_p
                    xtevent `y' `Xproxy' i.loc_num#YM, ///
                        pol(MontoTMO_perc) pre(2) post(0) ///
                        overidpre(5) overidpost(8) ///
                        norm(-1) diffavg proxy(TM_p) first
                }

                estimates store `mname'
                local models  "`models' `mname'"
                local mtitles `"`mtitles' "`speclab' | `csetlab'""'
            }
        }

        ************************************************************
        * 5.3) Exportar tablas (LaTeX + CSV)
        ************************************************************
        esttab `models' using "`outtex'", replace tex ///
            mtitles(`mtitles') ///
            keep(_k_eq_*) ///
            indicate( ///
                "Controles programa = proporcion_lunes Monto_TMO_Pob_porc CM_Monto_perc" ///
                "Controles contexto = Precipi Nlights TM_p" ///
                "Unit trends = *.COD_UPZ_num#c.YW" ///
            ) ///
            label se star(* 0.10 ** 0.05 *** 0.01) ///
            nonumbers

        esttab `models' using "`outcsv'", replace csv ///
            mtitles(`mtitles') ///
            keep(_k_eq_*) ///
            indicate( ///
                "Controles programa = proporcion_lunes Monto_TMO_Pob_porc CM_Monto_perc" ///
                "Controles contexto = Precipi Nlights TM_p" ///
                "Unit trends = *.COD_UPZ_num#c.YW" ///
            ) ///
            label se star(* 0.10 ** 0.05 *** 0.01) ///
            nonumbers

        ************************************************************
        * 5.4) Extraer coeficientes y graficar (SIN preserve anidado)
        ************************************************************
        * Guardar dataset actual para volver luego (evita r(621))
        tempfile base
        quietly save `base', replace

        tempfile esdata
        tempname H

        postfile `H' str32 model str12 spec str8 cset ///
            double tau b se using `esdata', replace

        foreach m of local models {

            quietly estimates restore `m'
            matrix bmat = e(b)
            matrix Vmat = e(V)

            * inferir spec y cset desde m_<spec>_<cset>
            local mm  = subinstr("`m'","m_","",1)
            local mm2 = subinstr("`mm'","_"," ",.)
            local spec2 : word 1 of `mm2'
            local cset2 : word 2 of `mm2'

            local cn : colnames bmat
            foreach nm of local cn {

                if regexm("`nm'","^_k_eq_") {

                    local stub = subinstr("`nm'","_k_eq_","",.)
                    local t = .

                    * parser robusto (m/p, enteros, t-2, -2, etc.)
                    if regexm("`stub'","^m([0-9]+)$")        local t = -real(regexs(1))
                    else if regexm("`stub'","^p([0-9]+)$")   local t =  real(regexs(1))
                    else if regexm("`stub'","^([0-9]+)$")    local t =  real(regexs(1))
                    else if regexm("`stub'","(-?[0-9]+)")    local t =  real(regexs(1))

                    if `t'!=. {
                        local j = colnumb(bmat,"`nm'")
                        local bval  = bmat[1,`j']
                        local seval = sqrt(Vmat[`j',`j'])
                        post `H' ("`m'") ("`spec2'") ("`cset2'") (`t') (`bval') (`seval')
                    }
                }
            }
        }
        postclose `H'

        use `esdata', clear
        count
        if r(N)==0 {
            di as err ">> WARNING: esdata vacío para y=`y' muestra=`tag'. Revisa nombres de _k_eq_*."
            use `base', clear
        }
        else {

            gen ci_lo = b - 1.96*se
            gen ci_hi = b + 1.96*se

            * Labels
            gen str20 csetlab = ""
            replace csetlab = "Sin controles"       if cset=="none"
            replace csetlab = "Controles programa"  if cset=="prog"
            replace csetlab = "Controles contexto"  if cset=="ctx"
            replace csetlab = "Programa + contexto" if cset=="both"

            gen str25 speclab = ""
            replace speclab = "TWFE"               if spec=="twfe"
            replace speclab = "TWFE + Unit Trends" if spec=="unittrends"
            replace speclab = "Proxy-IV"           if spec=="proxyiv"

            * Offsets
            gen double tau_off = tau
            replace tau_off = tau - 0.18 if cset=="none"
            replace tau_off = tau - 0.06 if cset=="prog"
            replace tau_off = tau + 0.06 if cset=="ctx"
            replace tau_off = tau + 0.18 if cset=="both"

            gen double tau_spec = tau
            replace tau_spec = tau - 0.12 if spec=="proxyiv"
            replace tau_spec = tau         if spec=="twfe"
            replace tau_spec = tau + 0.12 if spec=="unittrends"

            ************************************************************
            * FIG A: panel por spec (csets dentro de spec)
            ************************************************************
            twoway ///
                (rcap ci_lo ci_hi tau_off if cset=="none",  legend(label(1 "Sin controles"))) ///
                (scatter b tau_off if cset=="none",  msymbol(O)) ///
                (rcap ci_lo ci_hi tau_off if cset=="prog",  legend(label(3 "Controles programa"))) ///
                (scatter b tau_off if cset=="prog",  msymbol(D)) ///
                (rcap ci_lo ci_hi tau_off if cset=="ctx",   legend(label(5 "Controles contexto"))) ///
                (scatter b tau_off if cset=="ctx",   msymbol(T)) ///
                (rcap ci_lo ci_hi tau_off if cset=="both",  legend(label(7 "Programa + contexto"))) ///
                (scatter b tau_off if cset=="both",  msymbol(S)) ///
                , ///
                by(speclab, cols(1) note("") ///
                   title("Event study (`y' | `tag'): por especificación")) ///
                xline(0, lpattern(dash)) yline(0, lpattern(dash)) ///
                xtitle("Periods since the event") ytitle("Average effect") ///
                legend(order(1 3 5 7) pos(6) ring(1) cols(1))

            graph export "`figdir'\eventstudy_by_spec_`y'_`tag'.png", replace width(2400)
            graph export "`figdir'\eventstudy_by_spec_`y'_`tag'.pdf", replace

            ************************************************************
            * FIG B: panel por controles (2x2) specs dentro de cset
            ************************************************************
            twoway ///
                (rcap ci_lo ci_hi tau_spec if spec=="proxyiv",    lwidth(vthin) legend(label(1 "Proxy-IV"))) ///
                (scatter b tau_spec if spec=="proxyiv",           msymbol(O) msize(small)) ///
                (rcap ci_lo ci_hi tau_spec if spec=="twfe",       lwidth(vthin) legend(label(3 "TWFE"))) ///
                (scatter b tau_spec if spec=="twfe",              msymbol(D) msize(small)) ///
                (rcap ci_lo ci_hi tau_spec if spec=="unittrends", lwidth(vthin) legend(label(5 "TWFE + Unit Trends"))) ///
                (scatter b tau_spec if spec=="unittrends",        msymbol(T) msize(small)) ///
                , ///
                by(csetlab, cols(2) note("") ///
                   title("Event study (`y' | `tag'): por controles") compact) ///
                xline(0, lpattern(dash)) yline(0, lpattern(dash)) ///
                xtitle("Periods since the event") ytitle("Average effect") ///
                legend(order(1 3 5) pos(6) ring(1) cols(1) size(small))

            graph export "`figdir'\eventstudy_by_controls_`y'_`tag'.png", replace width(2800)
            graph export "`figdir'\eventstudy_by_controls_`y'_`tag'.pdf", replace

            ************************************************************
            * FIG C: individuales por spec
            ************************************************************
            foreach s in twfe unittrends proxyiv {

                local ttl ""
                if "`s'"=="twfe"       local ttl "TWFE"
                if "`s'"=="unittrends" local ttl "TWFE + Unit Trends"
                if "`s'"=="proxyiv"    local ttl "Proxy-IV"

                twoway ///
                    (rcap ci_lo ci_hi tau_off if spec=="`s'" & cset=="none",  legend(label(1 "Sin controles"))) ///
                    (scatter b tau_off if spec=="`s'" & cset=="none",  msymbol(O)) ///
                    (rcap ci_lo ci_hi tau_off if spec=="`s'" & cset=="prog",  legend(label(3 "Controles programa"))) ///
                    (scatter b tau_off if spec=="`s'" & cset=="prog",  msymbol(D)) ///
                    (rcap ci_lo ci_hi tau_off if spec=="`s'" & cset=="ctx",   legend(label(5 "Controles contexto"))) ///
                    (scatter b tau_off if spec=="`s'" & cset=="ctx",   msymbol(T)) ///
                    (rcap ci_lo ci_hi tau_off if spec=="`s'" & cset=="both",  legend(label(7 "Programa + contexto"))) ///
                    (scatter b tau_off if spec=="`s'" & cset=="both",  msymbol(S)) ///
                    , ///
                    title("Event study (`y' | `tag'): `ttl'") ///
                    xline(0, lpattern(dash)) yline(0, lpattern(dash)) ///
                    xtitle("Periods since the event") ytitle("Average effect") ///
                    legend(order(1 3 5 7) pos(6) ring(1) cols(2))

                graph export "`figdir'\eventstudy_`s'_`y'_`tag'.png", replace width(2400)
                graph export "`figdir'\eventstudy_`s'_`y'_`tag'.pdf", replace
            }

            * Volver al dataset original
            use `base', clear
        }
    }

    restore
}





**# Bookmark #1

*Segunda versión 

clear all 
set maxvar 20000

use "RUTA_LOCAL/Tesis/Data/Procesados/Base_final_reg3.dta", replace

cd "RUTA_LOCAL/EXTERNO/Regs did_multiplegt"

/*
ssc install did_multiplegt, replace

net install did_multiplegt_stat, from("https://raw.githubusercontent.com/chaisemartinPackages/did_multiplegt_stat/main/STATA") replace

cap which gtools
if _rc ssc install gtools, replace

*/

xtset 

/**********************************************************************
* did_multiplegt (dyn) — Export SOLO GRÁFICAS (autocontenidas)
* Crea PNG + PDF por (muestra x outcome x set de controles)
* Carpeta de salida:
* RUTA_LOCAL/EXTERNO/Regs did_multiplegt
**********************************************************************/

************************************************************
* 0) Carpetas de salida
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
* 2) Filtro común de periodo (una sola vez)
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
local samples  "full tp10k"                // full = sin restricción; tp10k = TP27_PERSO>=10000
local csets    "prog ctx both"             // si quieres incluir none, agrega "none"

************************************************************
* 5) Parámetros DID (tu especificación actual)
************************************************************
local E   7     // effects(#)
local P   7     // placebo(#)  (placebo no puede ser mayor que effects)
local CPO 2     // continuous(#)
local WGT "TP27_PERSO"
local CLU "COD_UPZ_num"

* Bootstrap (recomendado con continuous). 1=on, 0=off
local USE_BOOT 1
local BREPS    200
local SEED     20260109

************************************************************
* 6) Loop por muestra x outcome x set de controles
************************************************************
foreach samp of local samples {

    preserve

    * Restricción de muestra adicional (si aplica)
    local samplab "FULL"
    if "`samp'"=="tp10k" {
        keep if TP27_PERSO >= 10000
        local samplab "UPZ_ge_10k"
    }

    foreach y of local ylist {

        foreach cset of local csets {

            ************************************************************
            * 6.1) Construir vector de controles
            ************************************************************
            local X ""
            local csetlab ""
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
            if "`cset'"=="none" {
                local X ""
                local csetlab "CTRL_NONE"
            }

            ************************************************************
            * 6.2) Tag autocontenido (limpio para nombres de archivo)
            ************************************************************
            local today = subinstr("`c(current_date)'"," ","",.)
            local tag "didDyn__Y_`y'__S_`samplab'__`csetlab'__E`E'_P`P'__cont`CPO'__w_`WGT'__cl_`CLU'__`today'"
            local tag = subinstr("`tag'","=","_",.)
            local tag = subinstr("`tag'","|","_",.)
            local tag = subinstr("`tag'"," ","",.)

            ************************************************************
            * 6.3) Guardar dataset base y definir rutas temporales
            ************************************************************
            tempfile base
            quietly save `base', replace

            tempfile res
            local respath "`res'.dta"

            ************************************************************
            * 6.4) Correr DID y guardar resultados (graph_off)
            ************************************************************
            if `USE_BOOT'==1 {
                did_multiplegt (dyn) ///
                    `y' ///
                    COD_UPZ_num YW ///
                    MontoTMO_perc, ///
                    effects(`E') ///
                    placebo(`P') ///
                    continuous(`CPO') ///
                    controls(`X') ///
                    weight(`WGT') ///
                    cluster(`CLU') ///
                    bootstrap(`BREPS', `SEED') ///
                    graph_off ///
                    save_results("`respath'")
            }
            else {
                did_multiplegt (dyn) ///
                    `y' ///
                    COD_UPZ_num YW ///
                    MontoTMO_perc, ///
                    effects(`E') ///
                    placebo(`P') ///
                    continuous(`CPO') ///
                    controls(`X') ///
                    weight(`WGT') ///
                    cluster(`CLU') ///
                    graph_off ///
                    save_results("`respath'")
            }

            ************************************************************
            * 6.5) Abrir resultados y preparar variables para la gráfica
            ************************************************************
            use "`respath'", clear

            * Identificar variable de tiempo relativo (tau)
            cap confirm variable effect
            if _rc {
                di as err "No encuentro variable 'effect' en save_results(). Revisa describe:"
                describe
                exit 198
            }
            rename effect tau

            * Identificar estimado y SE (nombres comunes)
            local bvar ""
            local svar ""
            foreach v in estimate b att effect_est {
                cap confirm variable `v'
                if !_rc local bvar "`v'"
            }
            foreach v in se stderr std_error {
                cap confirm variable `v'
                if !_rc local svar "`v'"
            }
            if "`bvar'"=="" | "`svar'"=="" {
                di as err "No encuentro variables de estimado/SE. Revisa describe:"
                describe
                exit 198
            }
            rename `bvar' b
            rename `svar' se

            * Intervalos de confianza
            cap confirm variable lb
            if _rc gen lb = b - 1.96*se
            cap confirm variable ub
            if _rc gen ub = b + 1.96*se

            ************************************************************
            * 6.6) Gráfica (corregida para evitar ') required')
            ************************************************************
            local notetxt "E=`E'  P=`P'  cont=`CPO'  w=`WGT'  cl=`CLU'"

            twoway ///
                (rcap lb ub tau, lwidth(vthin)) ///
                (scatter b tau, msize(small)) ///
                , ///
                xline(0, lpattern(dash)) ///
                yline(0, lpattern(dash)) ///
                xtitle("Event time (weeks)") ///
                ytitle("Effect on `y'") ///
                title("did_multiplegt dyn: `y' | `samplab' | `csetlab'") ///
                note("`notetxt'") ///
                legend(off)

            ************************************************************
            * 6.7) Export autocontenido
            ************************************************************
            graph export "`figdir'\`tag'.png", replace width(2400)
            graph export "`figdir'\`tag'.pdf", replace

            ************************************************************
            * 6.8) Volver al dataset base para continuar loops
            ************************************************************
            use `base', clear
        }
    }

    restore
}

di as result "OK: Gráficas exportadas en: `figdir'"


