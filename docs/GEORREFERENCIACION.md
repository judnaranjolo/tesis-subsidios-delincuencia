# Qué hace realmente el código de direcciones

## El piloto publicado

`tesis-preparacion-direcciones/normalizar.py` transforma texto y marca casos para revisión. No lee catastro, no consulta CHIP, no busca coordenadas y no hace cruces espaciales.

## Ruta catastral del notebook `001 Direcciones 2_0`

1. Lee las tablas de lotes y predios.
2. Conserva `predirecc` y `barmanpre` en predios, y `LotCodigo`, `ManzCodigo` y `geometry` en lotes.
3. Une `LotCodigo` con `barmanpre`. A continuación vuelve a cargar una copia de `Lote_Predio.pkl`; por ello la ejecución depende también de ese intermedio guardado.
4. Reproyecta la geometría a EPSG:3857 y calcula el centroide del lote.
5. Limpia las direcciones administrativas y `predirecc`, y las separa en componentes `sp1`, `sp2`, etc.
6. Une las direcciones mediante `sp1` a `sp6`. Las coincidencias heredan la geometría del lote.
7. Para algunos casos sin coincidencia construye una consulta con ciudad, localidad y barrio y usa `geocoder.osm`. Esa aproximación no equivale a localizar una vivienda.
8. Realiza asignaciones a UPZ mediante operaciones espaciales.

El mecanismo encontrado es un cruce con información catastral, pero **la clave usada no se llama CHIP**. No se encontró el término CHIP en los 51 archivos de código inventariados. Esto no descarta que existiera otra etapa fuera de las dos carpetas revisadas.

```mermaid
flowchart TD
    A[Tabla de predios: dirección y barmanpre] --> C[Unión con lotes]
    B[Lotes: LotCodigo y geometría] --> C
    C --> D[Centroide y dirección normalizada]
    E[Direcciones administrativas normalizadas] --> F[Comparación de seis componentes]
    D --> F
    F --> G[Coincidencia: geometría del lote]
    F --> H[Sin coincidencia: revisión o aproximación barrial OSM]
    G --> I[Asignación espacial a UPZ]
    H --> I
```

## Ruta de lotes procesados por IDECA

`001 Direcciones 3_0` limpia direcciones de DPS y SDIS, las exporta y organiza lotes. El script Stata `0098 Procesamiento georeferenciación IDEA.do` lee cinco Excel ya procesados, los concatena y descarta `estado == "false"`. No genera por sí mismo las coordenadas.

`002 join geof to unidades geog` combina las coordenadas existentes de SDIS con las procedentes de esos resultados IDECA, construye puntos a partir de longitud y latitud y los asigna a manzanas y UPZ. El paso de envío y procesamiento por IDECA no queda implementado en esos archivos; sus resultados se reciben como insumos.

## Hallazgos que requieren validación antes de reutilizar el flujo

- **Duplicados:** en `2_0`, la unión con `Lote_Predio_unique` se sobrescribe inmediatamente con otra unión contra `Lote_Predio`. Si hay varias coincidencias, pueden multiplicarse filas. Deben definirse cardinalidad, unicidad y tratamiento de ambigüedades.
- **Versiones de pandas:** varias sustituciones utilizan patrones como `^` o `.+` sin especificar `regex=True`. El comportamiento depende del entorno original. No se modificó silenciosamente esta lógica.
- **Precisión:** un centroide de lote o una coincidencia barrial no certifican una dirección exacta. Debe conservarse la fuente y calidad de cada georreferencia.
- **CRS y distancias:** hay centroides antes de explicitar una proyección métrica y reproyecciones a EPSG:3857. Hay que comprobar el CRS de cada insumo y la pertinencia de las distancias para Bogotá.
- **Parámetros de proximidad:** en `2_0` aparecen llamadas con `distance_col=1000` o `distance_col=200`. Ese argumento designa una columna; no establece una distancia máxima. En otras llamadas sí se utiliza `max_distance`.
- **Umbral inconsistente:** en `002 join` un comentario menciona 500 metros, pero la función usa 1000 como valor predeterminado.
- **Selección y empates:** las uniones internas pueden perder registros; `within` deja fuera puntos sobre límites y una unión por vecino más cercano puede devolver empates. Se necesitan controles de filas antes y después.
- **Faltantes:** el filtrado explícito observado se centra en latitud. También deben validarse longitud, rango y CRS antes de construir puntos.

Estos son hallazgos de lectura del código. No se ha medido su efecto en las estimaciones ni en la cobertura de georreferenciación de la tesis. La copia archivada conserva la lógica original, con cambios de publicación documentados.
