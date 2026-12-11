# practica_barras_pastel.py — Práctica guiada 4a-bis (Python)
# Pasos del análisis. Ejecuta desde la raíz del repositorio:
#   python scripts/practica_barras_pastel.py
#
# Requiere: pandas, matplotlib.
#
# Reglas del buen gráfico que debes aplicar:
#   - título que diga qué se muestra
#   - ejes con unidades ("Días registrados", "Ventas (USD)")
#   - escala desde cero en las barras
#   - barras ordenadas por magnitud y horizontales para etiquetas largas
#   - pastel solo con 2–4 categorías y mensaje de proporción
#   - gráficos guardados como archivo en figuras/

from pathlib import Path

import matplotlib

matplotlib.use("Agg")  # permite ejecutar sin pantalla

import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.ticker import FuncFormatter

AZUL, ORO = "#205080", "#8a6d1f"
COLOR_REGION = {"Sierra": AZUL, "Costa": ORO}
PALETA = ["#205080", "#3a6ea5", "#5b8fc9", "#c2a24a", "#8a6d1f"]
SALIDA = Path("figuras")
SALIDA.mkdir(exist_ok=True)


def guardar(fig, nombre):
    """Guarda la figura como PNG y libera la memoria."""
    fig.tight_layout()
    fig.savefig(SALIDA / f"{nombre}.png", dpi=150, bbox_inches="tight", facecolor="white")
    plt.close(fig)


def miles(x, _pos=None):
    """Formato de miles para el eje de ventas: 130000 -> '130,000'."""
    return f"{x:,.0f}"


def main():
    # ------------------------------------------------------------------
    # Paso 1: carga data/ventas_diarias.csv en `ventas`
    # ------------------------------------------------------------------
    ventas = pd.read_csv("data/ventas_diarias.csv")

    # ------------------------------------------------------------------
    # Paso 2: tablas de frecuencia (absoluta y relativa) por región y sucursal
    #         Verifica que las absolutas suman 280 y las relativas 1.0.
    # ------------------------------------------------------------------
    freq_region = pd.DataFrame(
        {
            "dias": ventas["region"].value_counts(),
            "relativa": ventas["region"].value_counts(normalize=True),
        }
    )
    freq_sucursal = pd.DataFrame(
        {
            "dias": ventas["sucursal"].value_counts(),
            "relativa": ventas["sucursal"].value_counts(normalize=True),
        }
    )

    # Las frecuencias deben cerrar: 280 días y 100 % de los registros.
    assert freq_region["dias"].sum() == len(ventas) == 280
    assert round(freq_region["relativa"].sum(), 10) == 1.0
    assert freq_sucursal["dias"].sum() == len(ventas) == 280
    assert round(freq_sucursal["relativa"].sum(), 10) == 1.0

    # ------------------------------------------------------------------
    # Paso 3: barras de días por región
    #         Verticales, ordenadas de mayor a menor, escala desde cero.
    # ------------------------------------------------------------------
    dias_region = freq_region["dias"].sort_values(ascending=False)
    fig, ax = plt.subplots(figsize=(7, 4))
    ax.bar(
        dias_region.index,
        dias_region.values,
        color=[COLOR_REGION[r] for r in dias_region.index],
    )
    ax.set_title("Días registrados por región (8 semanas)")
    ax.set_xlabel("Región")
    ax.set_ylabel("Días registrados")
    ax.set_ylim(0, 200)  # escala desde cero
    ax.bar_label(ax.containers[0], padding=3)
    ax.spines[["top", "right"]].set_visible(False)
    guardar(fig, "barras_dias_region")

    # ------------------------------------------------------------------
    # Paso 4: barras de días por sucursal
    #         Horizontales para etiquetas largas, escala desde cero.
    # ------------------------------------------------------------------
    dias_sucursal = freq_sucursal["dias"].sort_values(ascending=True)
    fig, ax = plt.subplots(figsize=(7, 4))
    ax.barh(dias_sucursal.index, dias_sucursal.values, color=AZUL)
    ax.set_title("Días registrados por sucursal (8 semanas)")
    ax.set_xlabel("Días registrados")
    ax.set_ylabel(None)
    ax.set_xlim(0, 60)  # escala desde cero
    ax.bar_label(ax.containers[0], padding=3)
    ax.spines[["top", "right"]].set_visible(False)
    guardar(fig, "barras_dias_sucursal")

    # ------------------------------------------------------------------
    # Paso 5: volumen por región y por sucursal + venta media por día
    # ------------------------------------------------------------------
    volumen_region = ventas.groupby("region")["ventas"].sum()
    volumen_sucursal = ventas.groupby("sucursal")["ventas"].sum()

    resumen_region = pd.DataFrame(
        {
            "dias": freq_region["dias"],
            "pct_dias": freq_region["relativa"],
            "ventas": volumen_region,
        }
    )
    resumen_region["pct_volumen"] = resumen_region["ventas"] / resumen_region["ventas"].sum()
    resumen_region["venta_media_dia"] = resumen_region["ventas"] / resumen_region["dias"]

    # ------------------------------------------------------------------
    # Paso 6: barras de volumen
    #         Región: verticales. Sucursal: horizontales y ordenadas.
    # ------------------------------------------------------------------
    volumen_region_ord = volumen_region.sort_values(ascending=False)
    fig, ax = plt.subplots(figsize=(7, 4))
    ax.bar(
        volumen_region_ord.index,
        volumen_region_ord.values,
        color=[COLOR_REGION[r] for r in volumen_region_ord.index],
    )
    ax.set_title("Ventas totales por región (8 semanas)")
    ax.set_xlabel("Región")
    ax.set_ylabel("Ventas (USD)")
    ax.set_ylim(0, volumen_region_ord.max() * 1.15)  # escala desde cero
    ax.yaxis.set_major_formatter(FuncFormatter(miles))
    ax.bar_label(
        ax.containers[0],
        labels=[f"{v:,.0f}" for v in volumen_region_ord.values],
        padding=3,
    )
    ax.spines[["top", "right"]].set_visible(False)
    guardar(fig, "barras_volumen_region")

    volumen_sucursal_ord = volumen_sucursal.sort_values(ascending=True)
    fig, ax = plt.subplots(figsize=(7, 4))
    ax.barh(volumen_sucursal_ord.index, volumen_sucursal_ord.values, color=AZUL)
    ax.set_title("Ventas totales por sucursal (8 semanas)")
    ax.set_xlabel("Ventas (USD)")
    ax.set_ylabel(None)
    ax.set_xlim(0, volumen_sucursal.max() * 1.15)  # escala desde cero
    ax.xaxis.set_major_formatter(FuncFormatter(miles))
    ax.bar_label(
        ax.containers[0],
        labels=[f"{v:,.0f}" for v in volumen_sucursal_ord.values],
        padding=3,
    )
    ax.spines[["top", "right"]].set_visible(False)
    guardar(fig, "barras_volumen_sucursal")

    # ------------------------------------------------------------------
    # Paso 7: pastel de región (2 categorías)
    #         Pastel solo cuando hay pocas categorías y el mensaje es la
    #         proporción. Comparar magnitudes exactas sigue siendo tarea
    #         de las barras.
    # ------------------------------------------------------------------
    fig, ax = plt.subplots(figsize=(6, 5))
    ax.pie(
        dias_region.values,
        labels=dias_region.index,
        colors=[AZUL, ORO],
        autopct="%.1f%%",
        startangle=90,
        counterclock=False,
        wedgeprops={"edgecolor": "white", "linewidth": 1.5},
    )
    ax.set_title("Proporción de días por región")
    ax.set_ylabel(None)
    guardar(fig, "pastel_dias_region")

    # ------------------------------------------------------------------
    # Paso 8: pastel de sucursal (5 categorías) — participación por volumen
    #         Con 5 porciones el ojo no distingue diferencias pequeñas:
    #         sirve como ilustración, no como herramienta de comparación.
    # ------------------------------------------------------------------
    volumen_sucursal_pie = volumen_sucursal.sort_values(ascending=False)
    fig, ax = plt.subplots(figsize=(7, 5))
    ax.pie(
        volumen_sucursal_pie.values,
        labels=volumen_sucursal_pie.index,
        colors=PALETA,
        autopct="%.1f%%",
        startangle=90,
        counterclock=False,
        pctdistance=0.75,
        wedgeprops={"edgecolor": "white", "linewidth": 1.5},
    )
    ax.set_title("Participación en ventas por sucursal (USD)")
    ax.set_ylabel(None)
    guardar(fig, "pastel_volumen_sucursal")

    # ------------------------------------------------------------------
    # Paso 9: imprime las tablas de referencia y confirma los 6 gráficos
    # ------------------------------------------------------------------
    print("\nFrecuencia absoluta y relativa por región:")
    print(freq_region.assign(relativa=lambda d: d["relativa"].map("{:.3f}".format)))
    print("\nFrecuencia absoluta y relativa por sucursal:")
    print(freq_sucursal.assign(relativa=lambda d: d["relativa"].map("{:.3f}".format)))
    print("\nDías vs. volumen por región:")
    print(
        resumen_region.assign(
            pct_dias=lambda d: d["pct_dias"].map("{:.1%}".format),
            pct_volumen=lambda d: d["pct_volumen"].map("{:.1%}".format),
            venta_media_dia=lambda d: d["venta_media_dia"].map("{:,.0f}".format),
            ventas=lambda d: d["ventas"].map("{:,.0f}".format),
        )
    )
    print("\nVolumen y venta media por día por sucursal:")
    print(
        pd.DataFrame(
            {
                "dias": freq_sucursal["dias"],
                "ventas": volumen_sucursal.map("{:,.0f}".format),
                "venta_media_dia": (volumen_sucursal / freq_sucursal["dias"]).map(
                    "{:,.0f}".format
                ),
            }
        )
    )
    print("\nGráficos generados:")
    for nombre in [
        "barras_dias_region",
        "barras_dias_sucursal",
        "barras_volumen_region",
        "barras_volumen_sucursal",
        "pastel_dias_region",
        "pastel_volumen_sucursal",
    ]:
        print(f"  - {SALIDA / (nombre + '.png')}")
    print(f"\nListo: revisa los gráficos en {SALIDA}/")


if __name__ == "__main__":
    main()
