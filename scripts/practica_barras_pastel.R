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
dir.create("figuras", showWarnings = FALSE)


guardar <- function(p, nombre, width = 7, height = 4) {
  ggsave(file.path("figuras", paste0(nombre, ".png")),
         p, width = width, height = height, dpi = 150, bg = "white")
}


# ---------------------------------------------------------------------------
# TODO 1: carga data/ventas_diarias.csv en `ventas`
#         Pista: read.csv("data/ventas_diarias.csv")
# ---------------------------------------------------------------------------
ventas <- read.csv("data/ventas_diarias.csv")

# ---------------------------------------------------------------------------
# TODO 2: tablas de frecuencia (absoluta y relativa) por región y sucursal
#         Pista: count(region) |> mutate(prop = n / sum(n))
#         Verifica que las absolutas suman 280 y las relativas 1.0.
# ---------------------------------------------------------------------------
dias_region <- ventas |>
  count(region) |>
  mutate(prop = n / sum(n))

dias_sucursal <- ventas |>
  count(sucursal) |>
  mutate(prop = n / sum(n))

stopifnot(
  sum(dias_region$n) == 280,
  sum(dias_sucursal$n) == 280,
  abs(sum(dias_region$prop) - 1) < 1e-9,
  abs(sum(dias_sucursal$prop) - 1) < 1e-9
)

# ---------------------------------------------------------------------------
# TODO 3: barras de días por región
#         - geom_col() con reorder(region, -n)
#         - labs(title, x = "Región", y = "Días registrados")
#         - escala desde cero: scale_y_continuous(limits = c(0, 200))
#         - guardar con guardar(p, "barras_dias_region")
# ---------------------------------------------------------------------------
p <- ggplot(dias_region, aes(x = reorder(region, -n), y = n)) +
  geom_col(fill = AZUL) +
  labs(title = "Días registrados por región",
       x = "Región", y = "Días registrados") +
  scale_y_continuous(limits = c(0, 200))
guardar(p, "barras_dias_region")

# ---------------------------------------------------------------------------
# TODO 4: barras de días por sucursal
#         - horizontales: aes(x = n, y = reorder(sucursal, n)) + geom_col()
#         - x = "Días registrados", y = NULL
#         - scale_x_continuous(limits = c(0, 60))
#         - guardar "barras_dias_sucursal"
# ---------------------------------------------------------------------------
p <- ggplot(dias_sucursal, aes(x = n, y = reorder(sucursal, n))) +
  geom_col(fill = AZUL) +
  labs(title = "Días registrados por sucursal",
       x = "Días registrados", y = NULL) +
  scale_x_continuous(limits = c(0, 60))
guardar(p, "barras_dias_sucursal")

# ---------------------------------------------------------------------------
# TODO 5: volumen por región y por sucursal
#         Pista: group_by(region) |> summarise(ventas = sum(ventas))
#                group_by(sucursal) |> summarise(ventas = sum(ventas))
#         Calcula también la venta media por día (volumen / días).
# ---------------------------------------------------------------------------
volumen_region <- ventas |>
  group_by(region) |>
  summarise(ventas = sum(ventas), .groups = "drop") |>
  left_join(dias_region, by = "region") |>
  mutate(media_por_dia = ventas / n)

volumen_sucursal <- ventas |>
  group_by(sucursal) |>
  summarise(ventas = sum(ventas), .groups = "drop") |>
  left_join(dias_sucursal, by = "sucursal") |>
  mutate(media_por_dia = ventas / n)

# ---------------------------------------------------------------------------
# TODO 6: barras de volumen
#         - por región: geom_col(), eje Y "Ventas (USD)",
#           escala desde cero y labels = label_comma().
#         - por sucursal: horizontales y ordenadas por magnitud,
#           eje X "Ventas (USD)".
#         - guardar "barras_volumen_region" y "barras_volumen_sucursal".
# ---------------------------------------------------------------------------
p <- ggplot(volumen_region, aes(x = reorder(region, -ventas), y = ventas)) +
  geom_col(fill = ORO) +
  labs(title = "Ventas totales por región",
       x = "Región", y = "Ventas (USD)") +
  scale_y_continuous(limits = c(0, NA), labels = label_comma())
guardar(p, "barras_volumen_region")

p <- ggplot(volumen_sucursal,
            aes(x = ventas, y = reorder(sucursal, ventas))) +
  geom_col(fill = ORO) +
  labs(title = "Ventas totales por sucursal",
       x = "Ventas (USD)", y = NULL) +
  scale_x_continuous(limits = c(0, NA), labels = label_comma())
guardar(p, "barras_volumen_sucursal")

# ---------------------------------------------------------------------------
# TODO 7: pastel de región (2 categorías)
#         - geom_col(width = 1) + coord_polar("y") + theme_void()
#         - etiquetas con percent(prop, accuracy = 0.1) y geom_text()
#         - guardar "pastel_dias_region"
#         - En el informe: ¿aporta algo frente a las barras?
# ---------------------------------------------------------------------------
p <- ggplot(dias_region, aes(x = "", y = n, fill = region)) +
  geom_col(width = 1) +
  geom_text(aes(label = percent(prop, accuracy = 0.1)),
            position = position_stack(vjust = 0.5)) +
  coord_polar("y") +
  scale_fill_manual(values = c(Sierra = AZUL, Costa = ORO)) +
  labs(title = "Proporción de días por región", fill = NULL) +
  theme_void()
guardar(p, "pastel_dias_region")

# ---------------------------------------------------------------------------
# TODO 8: pastel de sucursal (5 categorías)
#         - mismo esquema, con la participación por volumen
#         - guardar "pastel_volumen_sucursal"
#         - En el informe: ¿se distingue la porción mayor de la segunda?
# ---------------------------------------------------------------------------
p <- ggplot(volumen_sucursal, aes(x = "", y = ventas, fill = sucursal)) +
  geom_col(width = 1) +
  geom_text(aes(label = percent(ventas / sum(ventas), accuracy = 0.1)),
            position = position_stack(vjust = 0.5)) +
  coord_polar("y") +
  scale_fill_manual(values = c("#205080", "#8a6d1f", "#4c956c",
                               "#e09f3e", "#8e6c8a")) +
  labs(title = "Proporción de ventas por sucursal", fill = NULL) +
  theme_void()
guardar(p, "pastel_volumen_sucursal")

# ---------------------------------------------------------------------------
# TODO 9: imprime las tablas de referencia y confirma los 6 gráficos
#         Pista: print(...) y cat("Listo: revisa los gráficos en figuras/\n")
# ---------------------------------------------------------------------------
cat("Frecuencia por región:\n")
print(dias_region)
cat("\nFrecuencia por sucursal:\n")
print(dias_sucursal)
cat("\nResumen por región:\n")
print(select(volumen_region, region, n, prop, ventas, media_por_dia))
cat("\nResumen por sucursal:\n")
print(select(volumen_sucursal, sucursal, n, prop, ventas, media_por_dia))
cat("\nVerificación: frecuencias absolutas suman 280 y relativas suman 1.0.\n")
cat(paste(
  "Gráficos creados: barras_dias_region, barras_dias_sucursal,",
  "barras_volumen_region, barras_volumen_sucursal, pastel_dias_region",
  "y pastel_volumen_sucursal.\n"
))

cat("Listo: revisa los gráficos en figuras/\n")
