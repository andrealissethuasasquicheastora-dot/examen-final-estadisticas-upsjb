# examen-final-estadisticas-upsjb
Repositorio de prácticas, códigos y análisis del curso de Sistematización y Métodos Estadísticos
# Examen Final - Sistematización y Métodos Estadísticos

Repositorio público correspondiente al examen final del curso de Sistematización y Métodos Estadísticos (UPSJB). Incluye la base de datos original, el script de análisis en R, el documento reproducible y el informe generado.

## Contenido del repositorio
- `datos_salud_actividad_física.xlsx`: Base de datos original utilizada en el análisis (90 observaciones).
- `análisis-examen-final.R`: Script en R con el procesamiento de datos, generación de tablas y modelo de regresión lineal (`modelo_glucosa`).
- `informe_examen_final.qmd`: Documento reproducible del análisis.
- Informe generado (PDF): Documento exportado con el desarrollo y capturas del entregable.

## Instrucciones para reproducir el análisis
1. Descargar o clonar el repositorio y ubicar `datos_salud_actividad_física.xlsx` en la ruta esperada (`data/datos_salud_actividad_física.xlsx` o ajustar la ruta en el código según tu carpeta local).
2. Abrir [RStudio](https://posit.co/download/rstudio-desktop/) (o [Posit Cloud](https://posit.cloud/)) y cargar los paquetes necesarios (`tidyverse`, `rio`, `here`).
3. Ejecutar el script `análisis-examen-final.R` o correr los bloques de código de `informe_examen_final.qmd` para reproducir las tablas y el modelo estadístico.
