# practica_barras_pastel.R — Práctica guiada 4a-bis (R)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   Rscript scripts/practica_barras_pastel.R
#
# Requiere: ggplot2, dplyr, scales.
#
# Reglas del buen gráfico que debes aplicar:
#   - título que diga qué se muestra
#   - ejes con unidades ("Días registrados", "Ventas (USD)")
#   - escala desde cero en las barras
#   - barras ordenadas por magnitud y horizontales para etiquetas largas
#   - pastel solo con 2–4 categorías y mensaje de proporción
#   - gráficos guardados como archivo en figuras/

library(ggplot2)
library(dplyr)
library(scales)

AZUL <- "#205080"; ORO <- "#8a6d1f"
PALETA <- c(
  "Guayaquil Centro" = "#205080",
  "Guayaquil Norte"  = "#3a6ea5",
  "Cuenca"           = "#5b8fc9",
  "Quito Norte"      = "#c2a24a",
  "Quito Sur"        = "#8a6d1f"
)
dir.create("figuras", showWarnings = FALSE)


guardar <- function(p, nombre, width = 7, height = 4) {
  ggsave(file.path("figuras", paste0(nombre, ".png")),
         p, width = width, height = height, dpi = 150, bg = "white")
}


# ---------------------------------------------------------------------------
# TODO 1: carga data/ventas_diarias.csv en `ventas`
# ---------------------------------------------------------------------------
ventas <- read.csv("data/ventas_diarias.csv", stringsAsFactors = FALSE)

# ---------------------------------------------------------------------------
# TODO 2: tablas de frecuencia (absoluta y relativa) por región y sucursal
#         Verifica que las absolutas suman 280 y las relativas 1.0.
# ---------------------------------------------------------------------------
freq_region <- ventas |>
  count(region, name = "dias") |>
  mutate(relativa = dias / sum(dias)) |>
  arrange(desc(dias))

freq_sucursal <- ventas |>
  count(sucursal, name = "dias") |>
  mutate(relativa = dias / sum(dias)) |>
  arrange(desc(dias))

# Las frecuencias deben cerrar: 280 días y 100 % de los registros.
stopifnot(
  nrow(ventas) == 280,
  sum(freq_region$dias) == 280,
  sum(freq_sucursal$dias) == 280,
  isTRUE(all.equal(sum(freq_region$relativa), 1)),
  isTRUE(all.equal(sum(freq_sucursal$relativa), 1))
)

# ---------------------------------------------------------------------------
# TODO 3: barras de días por región
#         Verticales, ordenadas de mayor a menor, escala desde cero.
# ---------------------------------------------------------------------------
p <- ggplot(freq_region, aes(x = reorder(region, -dias), y = dias, fill = region)) +
  geom_col(show.legend = FALSE) +
  geom_text(aes(label = dias), vjust = -0.4) +
  scale_fill_manual(values = c("Sierra" = AZUL, "Costa" = ORO)) +
  scale_y_continuous(limits = c(0, 200), expand = expansion(mult = c(0, 0.02))) +
  labs(
    title = "Días registrados por región (8 semanas)",
    x = "Región",
    y = "Días registrados"
  ) +
  theme_minimal()
guardar(p, "barras_dias_region")

# ---------------------------------------------------------------------------
# TODO 4: barras de días por sucursal
#         Horizontales para etiquetas largas, escala desde cero.
# ---------------------------------------------------------------------------
p <- ggplot(freq_sucursal, aes(x = dias, y = reorder(sucursal, dias))) +
  geom_col(fill = AZUL) +
  geom_text(aes(label = dias), hjust = -0.2) +
  scale_x_continuous(limits = c(0, 60), expand = expansion(mult = c(0, 0.02))) +
  labs(
    title = "Días registrados por sucursal (8 semanas)",
    x = "Días registrados",
    y = NULL
  ) +
  theme_minimal()
guardar(p, "barras_dias_sucursal")

# ---------------------------------------------------------------------------
# TODO 5: volumen por región y por sucursal + venta media por día
# ---------------------------------------------------------------------------
vol_region <- ventas |>
  group_by(region) |>
  summarise(ventas = sum(ventas), dias = n(), .groups = "drop") |>
  arrange(desc(ventas)) |>
  mutate(
    pct_dias = dias / sum(dias),
    pct_volumen = ventas / sum(ventas),
    venta_media_dia = ventas / dias
  )

vol_sucursal <- ventas |>
  group_by(sucursal) |>
  summarise(ventas = sum(ventas), dias = n(), .groups = "drop") |>
  arrange(desc(ventas)) |>
  mutate(venta_media_dia = ventas / dias)

# ---------------------------------------------------------------------------
# TODO 6: barras de volumen
#         Región: verticales. Sucursal: horizontales y ordenadas.
# ---------------------------------------------------------------------------
p <- ggplot(vol_region, aes(x = reorder(region, -ventas), y = ventas, fill = region)) +
  geom_col(show.legend = FALSE) +
  geom_text(aes(label = comma(ventas)), vjust = -0.4) +
  scale_fill_manual(values = c("Sierra" = AZUL, "Costa" = ORO)) +
  scale_y_continuous(
    limits = c(0, max(vol_region$ventas) * 1.15),
    labels = label_comma(),
    expand = expansion(mult = c(0, 0.02))
  ) +
  labs(
    title = "Ventas totales por región (8 semanas)",
    x = "Región",
    y = "Ventas (USD)"
  ) +
  theme_minimal()
guardar(p, "barras_volumen_region")

p <- ggplot(vol_sucursal, aes(x = ventas, y = reorder(sucursal, ventas))) +
  geom_col(fill = AZUL) +
  geom_text(aes(label = comma(ventas)), hjust = -0.1) +
  scale_x_continuous(
    limits = c(0, max(vol_sucursal$ventas) * 1.15),
    labels = label_comma(),
    expand = expansion(mult = c(0, 0.02))
  ) +
  labs(
    title = "Ventas totales por sucursal (8 semanas)",
    x = "Ventas (USD)",
    y = NULL
  ) +
  theme_minimal()
guardar(p, "barras_volumen_sucursal")

# ---------------------------------------------------------------------------
# TODO 7: pastel de región (2 categorías)
#         Pastel solo cuando hay pocas categorías y el mensaje es la
#         proporción; para comparar magnitudes exactas se usan las barras.
# ---------------------------------------------------------------------------
p <- ggplot(freq_region, aes(x = "", y = dias, fill = region)) +
  geom_col(width = 1, color = "white", linewidth = 1) +
  coord_polar("y", start = 0) +
  geom_text(
    aes(label = percent(relativa, accuracy = 0.1)),
    position = position_stack(vjust = 0.5),
    color = "white"
  ) +
  scale_fill_manual(values = c("Sierra" = AZUL, "Costa" = ORO)) +
  labs(title = "Proporción de días por región", fill = NULL) +
  theme_void()
guardar(p, "pastel_dias_region", width = 6, height = 5)

# ---------------------------------------------------------------------------
# TODO 8: pastel de sucursal (5 categorías) — participación por volumen
#         Con 5 porciones el ojo no distingue diferencias pequeñas:
#         sirve como ilustración, no como herramienta de comparación.
# ---------------------------------------------------------------------------
vol_pie <- vol_sucursal |>
  mutate(
    prop = ventas / sum(ventas),
    etiqueta = percent(prop, accuracy = 0.1),
    sucursal = reorder(sucursal, -ventas)
  )

p <- ggplot(vol_pie, aes(x = "", y = ventas, fill = sucursal)) +
  geom_col(width = 1, color = "white", linewidth = 1) +
  coord_polar("y", start = 0) +
  geom_text(
    aes(label = etiqueta),
    position = position_stack(vjust = 0.5),
    color = "white"
  ) +
  scale_fill_manual(values = PALETA) +
  labs(title = "Participación en ventas por sucursal (USD)", fill = NULL) +
  theme_void()
guardar(p, "pastel_volumen_sucursal")

# ---------------------------------------------------------------------------
# TODO 9: imprime las tablas de referencia y confirma los 6 gráficos
# ---------------------------------------------------------------------------
cat("\nFrecuencia absoluta y relativa por región:\n")
print(as.data.frame(freq_region |> mutate(relativa = round(relativa, 3))))

cat("\nFrecuencia absoluta y relativa por sucursal:\n")
print(as.data.frame(freq_sucursal |> mutate(relativa = round(relativa, 3))))

cat("\nDías vs. volumen por región:\n")
print(as.data.frame(
  vol_region |>
    mutate(across(c(pct_dias, pct_volumen), ~ percent(.x, accuracy = 0.1)))
))

cat("\nVolumen y venta media por día por sucursal:\n")
print(as.data.frame(
  vol_sucursal |> mutate(ventas = comma(ventas), venta_media_dia = comma(venta_media_dia))
))

cat("\nListo: revisa los gráficos en figuras/\n")
