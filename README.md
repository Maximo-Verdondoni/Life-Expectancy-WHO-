# Determinantes de la Esperanza de Vida

Análisis de los factores que determinan la esperanza de vida de un país mediante **regresión lineal y logística**, sobre datos de la OMS y la ONU (año 2015). Trabajo final del *Taller de Preprocesamiento de Datos* — Universidad Austral.

## Objetivo

Identificar y cuantificar los principales determinantes de la esperanza de vida a nivel global, mediante una estrategia de **modelado dual** sobre la misma variable respuesta:

- **Regresión lineal** → esperanza de vida en años (variable continua).
- **Regresión logística** → país de esperanza de vida *alta* vs. *baja* (variable binaria derivada de la anterior).

Al compartir las predictoras, ambos modelos permiten contrastar la misma pregunta desde dos enfoques.

## Datos

- **Fuente:** [Life Expectancy (WHO) — Kaggle](https://www.kaggle.com/datasets/kumarajarshi/life-expectancy-who), a partir del Global Health Observatory (OMS) y Naciones Unidas.
- **Recorte:** se filtra al año **2015** para obtener un corte transversal de **183 países** con observaciones independientes (los datos originales son de tipo panel país-año).
- **Archivo requerido:** `Life Expectancy Data.csv` en la raíz del repositorio.

## Metodología

1. **Pre-procesamiento**
   - Imputación de faltantes en cascada: *LOCF* (último valor de cada país) + mediana por grupo `Status` para países sin historial.
   - Descarte de variables no reportadas en 2015 (`Alcohol`, `Total expenditure`) y de baja calidad (`Population`).
   - Detección de atípicos por regla IQR; se conservan por corresponder a países reales.
2. **Análisis exploratorio:** distribución de la respuesta, matriz de correlaciones (multicolinealidad) y formas de relación con las predictoras principales.
3. **Regresión lineal:** modelo completo → depuración por VIF → selección por AIC (`stepAIC`) → verificación de supuestos → transformación logarítmica de `HIV/AIDS` → errores estándar robustos (HC3).
4. **Regresión logística:** modelo sobre la binaria `esperanza_alta` (excluyendo la variable continua para evitar *data leakage*), evaluación con matriz de confusión y curva ROC/AUC.
5. **Robustez y validación:** repetición de la logística con umbral alternativo (70 años) y validación externa del modelo de 2015 sobre los datos de 2010.

## Resultados principales

| Modelo | Métrica | Valor |
|---|---|---|
| Lineal | R² ajustado | 0.879 |
| Logístico (2015) | Accuracy · AUC | 90.7% · 0.969 |
| Logístico (robustez, umbral 70) | Accuracy · AUC | 95.6% · 0.991 |
| Logístico (validación externa, 2010) | Accuracy · AUC | 86.3% · 0.928 |

- El **desarrollo humano** (`Income composition of resources`) es el determinante dominante en ambos modelos.
- La **mortalidad adulta** y la **carga de enfermedad** (`HIV/AIDS`) reducen la esperanza de vida; la **cobertura de inmunización** tiene un efecto protector.
- El modelo mantiene su capacidad predictiva sobre un año no observado, evidenciando estabilidad temporal.

## Estructura del repositorio

```
├── Life Expectancy Data.csv       # Dataset (fuente Kaggle)
├── TP_Final.qmd                   # Análisis completo (Quarto)
├── TP_Final_Presentacion.qmd      # Presentación de la defensa (revealjs)
└── README.md
```

## Cómo reproducirlo

Requiere **R** (>= 4.2) y **Quarto**. Instalar los paquetes utilizados:

```r
install.packages(c(
  "tidyverse", "janitor", "car", "MASS", "broom",
  "sandwich", "lmtest", "caret", "pROC", "nortest",
  "ggcorrplot", "performance"
))
```

Luego, desde RStudio, abrir el `.qmd` y presionar **Render** (o `quarto render TP_Final.qmd` desde la terminal). El archivo `Life Expectancy Data.csv` debe estar en la misma carpeta.

## Autores

Paz Sevilla · Máximo Verdondoni — Universidad Austral
