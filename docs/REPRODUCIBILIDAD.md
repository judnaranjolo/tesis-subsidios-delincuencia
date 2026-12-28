# Reproducibilidad y edición para publicación

## Alcance

Esta edición permite examinar el trabajo de programación. No contiene los microdatos ni ofrece una reproducción validada de los cuadros del PDF. Se reunieron archivos de dos árboles locales de tesis; no se afirma que todas las variantes correspondan a la versión final depositada. En particular, los archivos cuyo nombre contiene `p2026` se conservan como revisiones posteriores, no como prueba del código usado en el documento final.

El [manifiesto](MANIFIESTO.json) enlaza cada archivo publicado con su ubicación relativa de origen y su huella SHA-256. Los originales no fueron modificados.

## Cambios realizados

- Agrupación temática y por lenguaje, manteniendo los nombres de archivo.
- Eliminación de todas las salidas, contadores, adjuntos y metadatos originales de notebooks.
- Sustitución de rutas absolutas por `RUTA_LOCAL/Tesis/...`, preservando nombres relativos de insumos.
- Sustitución de dos consultas literales a `geocoder.osm` por `CONSULTA_RETIRADA`.
- Adición de una detención inicial en Stata (`exit 198`), R (`stop`) y notebooks (`RuntimeError`).
- Documentación y validaciones de publicación nuevas, preparadas con asistencia de IA.

No se corrigieron las estimaciones, las reglas de negocio ni los problemas históricos del código. Las constantes metodológicas, cronologías y coeficientes escritos explícitamente en los scripts se conservan; no son ejemplos sintéticos. No se incluyen tablas exportadas, mapas de registros ni datos de participantes.

## Insumos esperados

| Grupo | Uso | Disponibilidad en este repositorio |
|---|---|---|
| DPS, SDIS y SDP | Programas, transferencias, hogares y direcciones | Bases no incluidas; requieren acceso autorizado |
| SIEDCO | Delitos y agregaciones temporales/territoriales | Bases no incluidas |
| IDECA y catastro | Lotes, predios, coordenadas recibidas y unidades territoriales | Capas y resultados no incluidos |
| DANE y proyecciones SDP | Manzanas, población, hogares y pobreza | Insumos externos no incluidos |
| Movilidad | Estaciones y validaciones de transporte | Insumos externos no incluidos |
| OSM | Consultas de puntos de interés y aproximaciones espaciales | Requiere servicio externo o insumo local según script |

Los nombres de archivo en el código permiten rastrear entradas y salidas esperadas, pero algunas rutas dependen de un directorio de trabajo cambiado dentro del mismo script. No basta con copiar todas las bases a una sola carpeta.

## Entornos

No se encontró un archivo de bloqueo del entorno original en el conjunto seleccionado. Por eso no se inventan versiones ni se ofrece un `requirements.txt` como entorno validado.

- Python/Jupyter: aparecen pandas, GeoPandas, NumPy, matplotlib, shapely, unidecode, openpyxl, tqdm y, según notebook, geocoder, seaborn, statsmodels, scikit-learn, pyrosm y herramientas de visualización. Hay importaciones exploratorias posiblemente innecesarias y dependencias de Windows como `winsound`.
- Stata: requiere instalación licenciada y comandos adicionales según especificación, entre ellos los invocados por los scripts. Algunas versiones incluyen instrucciones de instalación; conviene revisar y fijar las versiones antes de ejecutarlas.
- R: el script de controles espaciales carga `sf`, `osmdata`, `dplyr` y `ggplot2`, consulta OSM y exporta capas.

## Ruta para una reproducción futura

1. Seleccionar las especificaciones que correspondan al PDF final y separar las revisiones posteriores.
2. Crear una copia privada de trabajo y configurar las rutas de cada archivo.
3. Registrar fuentes, permisos, versiones, diccionarios y huellas de los insumos sin publicar los registros.
4. Preparar población, delitos y programas; resolver dependencias de direcciones y controles antes de integrar el panel.
5. Revisar cardinalidad de las uniones, pérdidas, empates y calidad espacial.
6. Fijar el entorno y contrastar cada resultado con la tabla o figura correspondiente del documento final.

No se incluye un script maestro que ejecute todo porque no se ha establecido y validado ese orden. Los notebooks y do-files contienen exploraciones, variantes y escrituras de intermedios que pueden sobrescribirse.

## Verificación de esta edición

`python verificar_publicacion.py` comprueba el inventario, las huellas del código, la ausencia de salidas y adjuntos en notebooks, las rutas absolutas y la exclusión de formatos de bases. Esta comprobación protege la edición publicada; no valida el modelo econométrico ni sustituye una revisión de privacidad de nuevos archivos.
