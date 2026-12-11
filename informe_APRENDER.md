# Aprender — Práctica 4a-bis: barras y pastel

## 1. Tablas de frecuencia absoluta y relativa

- **Qué es:** contar cuántas veces aparece cada categoría (frecuencia absoluta) y dividir ese conteo para el total (frecuencia relativa). En el deber, días por región y por sucursal.
- **Por qué importa:** es la base de todo gráfico categórico y permite verificar que no se perdió ningún registro: las absolutas suman 280 y las relativas 1.0.
- **Dónde apareció:** sección 1 del informe y `assert`/`stopifnot` de ambos scripts.
- **Buscar para estudiar:** «distribución de frecuencias absolutas y relativas», «value_counts pandas», «count dplyr».
- **Autoevaluación:**
  1. ¿Por qué la frecuencia relativa de cada sucursal es 0.2 y no 0.25?
  2. Si una tabla suma 279 en lugar de 280, ¿qué revisarías primero?
  3. ¿Qué diferencia hay entre frecuencia absoluta y porcentaje?

## 2. Base días vs. base dólares

- **Qué es:** la misma categoría (`region`) se puede medir por número de registros (días) o por suma de ventas (USD). La venta media por día une ambas bases.
- **Por qué importa:** evita la conclusión falsa de que la región con más días es la que más vende. En el deber, Sierra tiene 60 % de los días pero solo 51.8 % del volumen; Costa vende más por día.
- **Dónde apareció:** tabla comparativa de la sección 3 y respuesta final para gerencia.
- **Buscar para estudiar:** «frecuencia vs magnitud», «venta promedio por día», «agregación groupby suma y conteo».
- **Autoevaluación:**
  1. ¿Qué región tiene más días y cuál vende más por día?
  2. ¿Por qué no coinciden si se usan los mismos 280 registros?
  3. ¿Qué pasaría con la comparación si cada sucursal tuviera distinto número de días?

## 3. Reglas del buen gráfico de barras

- **Qué es:** título que declara la variable, ejes con unidades, escala desde cero, barras ordenadas por magnitud y horizontales cuando las etiquetas son largas.
- **Por qué importa:** una escala truncada o un orden arbitrario exagera diferencias y dificulta comparar. En el deber se aplicó a los cuatro gráficos de barras.
- **Dónde apareció:** secciones 2 y 4 del informe; `set_ylim(0, ...)`, `reorder()` y `barh()`/`coord_flip()` en los scripts.
- **Buscar para estudiar:** «bar chart best practices», «truncated axis misleading», «ordered bar chart horizontal labels».
- **Autoevaluación:**
  1. ¿Por qué las barras deben empezar en cero?
  2. ¿Cuándo conviene una barra horizontal en lugar de una vertical?
  3. ¿Qué cambia si ordenas las barras de mayor a menor?

## 4. Pastel: cuándo aporta y cuándo no

- **Qué es:** gráfico circular que representa proporciones de un total. Funciona con 2–4 categorías y cuando el mensaje es «qué parte del todo».
- **Por qué importa:** con 5 categorías los ángulos se confunden y no se pueden leer magnitudes exactas. En el deber, el pastel de región refuerza el 60/40; el de sucursal no permite comparar y se reemplaza por barras horizontales ordenadas.
- **Dónde apareció:** sección 5 del informe y `pie()`/`coord_polar()` de los scripts.
- **Buscar para estudiar:** «pie chart vs bar chart perception», «data-to-ink ratio», «cuándo usar gráfico circular».
- **Autoevaluación:**
  1. ¿Por qué el ojo compara mejor longitudes que ángulos?
  2. ¿Cuántas categorías como máximo aceptarías en un pastel y por qué?
  3. ¿Qué gráfico usarías para comparar 5 sucursales?

## 5. Reproducibilidad en Python y R

- **Qué es:** código comentado que corre desde la raíz del repositorio, lee rutas relativas (`data/ventas_diarias.csv`), guarda figuras en `figuras/` y verifica supuestos con `assert`/`stopifnot`.
- **Por qué importa:** permite que otra persona regenere el informe sin adivinar rutas ni resultados; es un criterio de la rúbrica y habilita el bonus por ambos lenguajes.
- **Dónde apareció:** `scripts/practica_barras_pastel.py`, `scripts/practica_barras_pastel.R` y `scripts/exportar_pdf.sh`.
- **Buscar para estudiar:** «reproducible analysis relative paths», «pandas matplotlib Agg», «ggplot2 ggsave», «Rscript desde la raíz».
- **Autoevaluación:**
  1. ¿Por qué el script usa `matplotlib.use("Agg")`?
  2. ¿Qué ventaja tiene `stopifnot()` frente a revisar los números a mano?
  3. ¿Qué debes hacer para que `Rscript` encuentre `data/ventas_diarias.csv`?
