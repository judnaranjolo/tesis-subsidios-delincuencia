# Subsidios y delincuencia: evidencia de Bogotá durante la pandemia

Código de investigación de la tesis de Julián D' Naranjo López. El proyecto reúne preparación de registros administrativos, georreferenciación, construcción de controles espaciales, estimación econométrica y visualización en **Stata, Python y R**.

**[Leer la tesis completa](documento/tesis.pdf)** · **[Depósito institucional](https://repositorio.uniandes.edu.co/bitstreams/24b8d28f-615e-4acf-8d1e-4fd713392a25/download)** · **[Explorar el código](docs/INDICE.md)** · **[Entender la georreferenciación](docs/GEORREFERENCIACION.md)**

## Qué contiene esta publicación

Una edición organizada del archivo de programación: **35 scripts de Stata, 13 notebooks de Python y un script de R**. Los nombres de las versiones históricas se conservan para permitir rastrear las decisiones de investigación. La organización y documentación de esta edición se prepararon con asistencia de IA.

Se publica código, no las bases administrativas ni sus exportaciones. Las salidas y los metadatos originales de los notebooks se retiraron. Dos archivos con referencias a un proyecto profesional externo permanecen fuera de esta publicación; están identificados en el índice.

## Recorrido por el proyecto

| Carpeta | Contenido |
|---|---|
| `codigo/01_preparacion` | Compilación de fuentes, población, programas de transferencias y delitos |
| `codigo/02_georreferenciacion` | Limpieza de direcciones, cruce catastral, consolidación IDECA y asignación espacial |
| `codigo/03_controles` | Pobreza, población, movilidad y puntos de interés de OpenStreetMap |
| `codigo/04_estimacion` | Integración de bases, especificaciones, instrumentos y ejercicios de robustez |
| `codigo/05_figuras_descriptivas` | Descriptivas, mapas, cronologías y gráficos de estimaciones |
| `codigo/99_auxiliares` | Conversiones y exploraciones complementarias |
| `docs` | Índice, explicación del método, dependencias y límites de reproducibilidad |
| `documento` | Documento final de la tesis |

## Cómo leer y usar el código

Empiece por el [índice](docs/INDICE.md) y la [guía de reproducibilidad](docs/REPRODUCIBILIDAD.md). Esta entrega es un archivo de investigación consultable, **no un proceso validado de ejecución integral**. Los archivos requieren insumos externos, configuración de rutas y selección de versiones; no deben ejecutarse todos en secuencia.

Cada archivo comienza con una detención explícita para evitar ejecutar accidentalmente lecturas, exportaciones o consultas externas. Para trabajar con él, cree una copia privada, configure las rutas `RUTA_LOCAL`, revise los insumos y retire la detención inicial. No se han ejecutado los modelos sobre los datos de la tesis durante la preparación de esta edición.

Para una demostración pequeña que funciona con ejemplos inventados y sin dependencias externas, consulte el [piloto de normalización de direcciones](https://github.com/judnaranjolo/tesis-preparacion-direcciones). Ese piloto no realiza el cruce catastral ni genera coordenadas.

## Valor docente

El material permite discutir trazabilidad de datos, uniones con claves duplicadas, calidad de direcciones, sistemas de referencia espacial, diferencias entre localización predial y aproximación barrial, y organización de especificaciones econométricas. Los hallazgos de revisión están descritos junto al método; no se presentan como errores corregidos ni como validación de resultados.

## Datos y condiciones de uso

No se distribuyen identificadores de participantes, microdatos, direcciones individuales ni capas derivadas de registros personales. La presencia del código no concede acceso a los insumos ni modifica sus condiciones de uso. Esta entrega no añade una licencia de software ni cambia las condiciones del documento institucional. Los originales locales se mantienen intactos.
