library(readr)

path <- "C:\\Users\\maxim\\Documents\\Austral\\3ro\\1C\\Taller Procesamiento Datos\\Final\\Life Expectancy Data.csv"

df_raw <- read_csv(path, col_names = TRUE)

df_2015 <- df_raw |>
  rename_with(trimws) |>       # Elimina espacios al inicio y final de los nombres
  filter(Year == 2015) |>       # Aislamos el corte transversal
  dplyr::select(-Year)


colSums(is.na(df_2015))

# 1) Partí del dataset COMPLETO (2000–2015), no del filtrado
df_full_test <- read_csv(path, col_names = TRUE)

# 2) LOCF dentro de cada país, ordenado por año
df_imp <- df_full_test %>%
  arrange(Country, Year) %>%
  group_by(Country) %>%
  fill(everything(), .direction = "down") %>%  # arrastra el último valor válido hacia adelante
  fill(everything(), .direction = "up") %>%    # red de seguridad si el primer año era NA
  ungroup()

# 3) Recién ahora filtrás a 2015
df_2015 <- df_imp %>% filter(Year == 2015)

# 4) ¿Qué sobrevivió? (acá confirmás si Alcohol/Total expenditure se salvaron)
colSums(is.na(df_2015))

