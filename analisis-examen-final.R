# Instalar paquetes (ejecutar solo una vez si aún no los tienes)
install.packages("tidyverse")
install.packages("rio")
install.packages("here")

# Cargar paquetes
library(tidyverse)
library(rio)
library(here)

datos <- import("C:/Users/María Fernanda/Documents/estadistica_upsjb/data/datos_salud_actividad_fisica.xlsx")

# Revisar dimensiones, estructura y valores perdidos
dim(datos)
glimpse(datos)
colSums(is.na(datos))


# Gráfico para Pregunta a: Actividad física vs Calidad del sueño
ggplot(datos, aes(x = actividad_fisica, fill = calidad_sueno)) +
  geom_bar(position = "fill") +
  labs(title = "Calidad del sueño según nivel de actividad física",
       x = "Actividad física", y = "Proporción", fill = "Calidad del sueño") +
  theme_minimal()

# Gráfico para Pregunta b: Glucosa en ayunas según Actividad física
ggplot(datos, aes(x = actividad_fisica, y = glucosa_ayunas_mg_dl, fill = actividad_fisica)) +
  geom_boxplot() +
  labs(title = "Niveles de glucosa según actividad física",
       x = "Actividad física", y = "Glucosa en ayunas (mg/dL)") +
  theme_minimal()



# b) Normalidad y prueba para glucosa según actividad física
shapiro.test(datos$glucosa_ayunas_mg_dl)
kruskal.test(glucosa_ayunas_mg_dl ~ actividad_fisica, data = datos)

# c) Regresión lineal simple: circunferencia abdominal predice glucosa en ayunas
modelo_glucosa <- lm(glucosa_ayunas_mg_dl ~ circunferencia_abdominal_cm, data = datos)
summary(modelo_glucosa)



# --- PUNTO 7: TRES TABLAS DE RESULTADOS  ---

# Tabla a: Actividad física vs calidad del sueño
tabla_a <- as.data.frame.matrix(addmargins(table(datos$actividad_fisica, datos$calidad_sueno)))
tabla_a

# Tabla b: Glucosa en ayunas según actividad física
tabla_b <- datos %>%
  group_by(actividad_fisica) %>%
  summarise(n = n(), mediana = median(glucosa_ayunas_mg_dl), ric = IQR(glucosa_ayunas_mg_dl))
tabla_b



# Tabla b: Glucosa en ayunas según actividad física
tabla_b <- datos %>%
  group_by(actividad_fisica) %>%
  summarise(n = n(), mediana = median(glucosa_ayunas_mg_dl), ric = IQR(glucosa_ayunas_mg_dl))
tabla_b

# Tabla c: Resumen del modelo de regresión lineal
tabla_c <- as.data.frame(summary(modelo_glucosa)$coefficients)
tabla_c

# Tabla c: Resumen del modelo de regresión lineal
tabla_c <- as.data.frame(summary(modelo_glucosa)$coefficients)
tabla_c