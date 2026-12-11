# Informe — Barras y pastel: reporte para gerencia (Práctica 4a-bis)

**Para:** Gerencia de RetailAndina S.A. · **De:** Ricardo León · Equipo de Business Intelligence · **Fecha:** 10/12/2026

**Repositorio:** https://github.com/Rick1751/IDSD422-lab4a-bis-barras-pastel

## Resumen ejecutivo

Comparamos los 280 registros diarios de las 5 sucursales (8 semanas, 28/09/2026–22/11/2026) contando **días** y sumando **dólares**. La Sierra concentra el 60.0 % de los días (168 de 280) porque tiene 3 sucursales frente a 2 de la Costa, pero solo el 51.8 % del volumen; la Costa vende más por día (USD 2,212 vs. USD 1,588). El reporte permite separar cobertura (días) de productividad (venta media por día) y decidir dónde actuar: reforzar la operación de la Costa y revisar el desempeño de Cuenca.

## 1. Tablas de frecuencia

### Por región

| Región | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Sierra | 168 | 0.600 |
| Costa | 112 | 0.400 |
| **Total** | **280** | **1.000** |

### Por sucursal

| Sucursal | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Quito Norte | 56 | 0.200 |
| Quito Sur | 56 | 0.200 |
| Guayaquil Centro | 56 | 0.200 |
| Guayaquil Norte | 56 | 0.200 |
| Cuenca | 56 | 0.200 |
| **Total** | **280** | **1.000** |

Las absolutas suman 280 y las relativas 1.000, como se verifica en el script con `assert`/`stopifnot`. La frecuencia de días mide **cuántos días de operación aporta cada categoría al panel**, no cuánto vende: como cada sucursal tiene exactamente 56 días, la diferencia regional (168 vs. 112) es solo el número de sucursales (3 vs. 2), no una mayor intensidad de venta.

## 2. Barras de días

| ![Días registrados por región](figuras/barras_dias_region.png) | ![Días registrados por sucursal](figuras/barras_dias_sucursal.png) |
|:---:|:---:|
| **Figura 1.** Días registrados por región. | **Figura 2.** Días registrados por sucursal. |

La Sierra duplica en días a la Costa (168 vs. 112; 60.0 % vs. 40.0 %). El gráfico usa título que declara la variable y el periodo, eje Y rotulado «Días registrados» y escala desde cero hasta 200, de modo que la altura es proporcional al conteo; las barras están ordenadas de mayor a menor.

Las cinco sucursales tienen exactamente 56 días (20.0 % cada una): el panel está balanceado y el gráfico no distingue ninguna sucursal. Se usaron barras horizontales porque las etiquetas son largas, con eje X en «Días registrados» y escala desde cero hasta 60; el valor se imprime al final de cada barra.

## 3. Días vs. volumen

| Región | Días | % días | Ventas (USD) | % volumen | Venta media por día |
|---|---:|---:|---:|---:|---:|
| Sierra | 168 | 60.0 % | 266,792 | 51.8 % | 1,588 |
| Costa | 112 | 40.0 % | 247,784 | 48.2 % | 2,212 |
| **Total** | **280** | **100.0 %** | **514,576** | **100.0 %** | **1,838** |

**Base declarada:** días = frecuencia de registros; dólares = suma de `ventas`. La región con más días es la **Sierra** (168, 60.0 %), pero la que más vende **por día** es la **Costa** (USD 2,212 vs. USD 1,588, un 39 % más). No coinciden porque los días reparten el panel por número de sucursales, mientras que el volumen depende de la productividad de cada una: la Sierra lidera el total (USD 266,792, 51.8 %) solo porque aporta 50 % más días-sucursal, no porque venda más cada día.

## 4. Barras de volumen

| ![Ventas totales por región](figuras/barras_volumen_region.png) | ![Ventas totales por sucursal](figuras/barras_volumen_sucursal.png) |
|:---:|:---:|
| **Figura 3.** Ventas totales por región. | **Figura 4.** Ventas totales por sucursal. |

La Sierra supera a la Costa en volumen total (USD 266,792 vs. USD 247,784; 51.8 % vs. 48.2 %), una diferencia de solo 3.6 puntos porcentuales pese a tener 20 puntos más de días. El gráfico es vertical, está ordenado de mayor a menor y usa eje Y «Ventas (USD)», separador de miles, etiquetas de valor y escala desde cero.

Guayaquil Centro lidera con USD 130,917 (25.4 % del total) y Cuenca cierra con USD 72,471 (14.1 %), una brecha de 1.8 veces. Las barras son **horizontales** para que las etiquetas largas se lean sin rotarlas y están **ordenadas por magnitud ascendente**, lo que permite comparar rankings de un vistazo; el eje X va en «Ventas (USD)» con separador de miles y escala desde cero.

Datos de apoyo por sucursal (mismos 56 días en todas):

| Sucursal | Ventas (USD) | % volumen | Venta media por día |
|---|---:|---:|---:|
| Guayaquil Centro | 130,917 | 25.4 % | 2,338 |
| Guayaquil Norte | 116,867 | 22.7 % | 2,087 |
| Quito Norte | 108,537 | 21.1 % | 1,938 |
| Quito Sur | 85,784 | 16.7 % | 1,532 |
| Cuenca | 72,471 | 14.1 % | 1,294 |

## 5. Pasteles

| ![Proporción de días por región](figuras/pastel_dias_region.png) | ![Participación en ventas por sucursal](figuras/pastel_volumen_sucursal.png) |
|:---:|:---:|
| **Figura 5.** Proporción de días por región. | **Figura 6.** Participación en ventas por sucursal. |

**Evaluación:** con solo dos categorías, el pastel comunica bien el mensaje de proporción («6 de cada 10 días son de la Sierra»), pero **no aporta nada frente a las barras**: no permite leer la magnitud absoluta (168 vs. 112) ni comparar con precisión, porque el ojo estima ángulos peor que longitudes. Se justifica únicamente como refuerzo del mensaje 60/40.

**Diagnóstico:** con cinco porciones no se puede comparar. Guayaquil Centro (25.4 %) y Guayaquil Norte (22.7 %) difieren en apenas 2.7 puntos y sus ángulos son casi idénticos; además hay que recorrer la leyenda para identificar cada porción y los porcentajes se amontonan. El pastel solo debe usarse con 2–4 categorías y cuando el mensaje sea la proporción. **Alternativa:** el gráfico de barras horizontales ordenadas de la sección 4, que muestra el ranking y las brechas con precisión.

## 6. Interpretación para gerencia

La región que vende más por día es la **Costa** (USD 2,212 por día-sucursal), no la Sierra (USD 1,588), y no coinciden porque los días miden cobertura —la Sierra tiene 3 sucursales y la Costa 2— mientras que el volumen mide productividad. Sierra gana en total por tamaño de red, no por eficiencia. Gerencia debería replicar las prácticas de Guayaquil Centro (USD 2,338/día, la más productiva) en Cuenca (USD 1,294/día, la más baja) y evaluar abrir o reforzar presencia en la Costa antes que ampliar la Sierra, cuya venta diaria ya está por debajo del promedio general (USD 1,838).

## Checklist antes de entregar

- [x] Las tablas cierran en 280 y 1.0.
- [x] Los títulos dicen qué se muestra.
- [x] Los ejes tienen unidades.
- [x] Las barras arrancan en cero.
- [x] Las barras de sucursal están ordenadas y son horizontales.
- [x] El pastel de región tiene una frase de evaluación.
- [x] El pastel de sucursal tiene un diagnóstico.
- [x] Cada gráfico tiene 2–3 líneas de interpretación con cifras.
- [x] El código corre desde la raíz del repositorio.
- [x] Los gráficos están guardados en `figuras/`.
