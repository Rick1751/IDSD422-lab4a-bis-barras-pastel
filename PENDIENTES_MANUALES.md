# Pendientes manuales

## 1. Subir los cambios al repositorio

```bash
git push origin main
```

Antes de ejecutarlo, confirma en GitHub que `origin` apunta a **tu fork** del repositorio y no al repositorio del docente.

## 2. Entregar en el aula virtual

- Sube **`informe_ENTREGA.pdf`** (3 páginas, con las 6 figuras incrustadas).
- Pega la **dirección del repositorio** (rama `main`) donde quedó el código.
- Si el aula virtual pide declarar el uso de IA, hazlo de forma honesta.
- No hace falta subir ZIP ni adjuntar el código aparte.

## 3. Revisión visual antes de enviar

- Abre `informe_ENTREGA.pdf` y confirma que las 6 figuras se leen bien al estar acomodadas de dos en dos.
- Verifica que el PDF tenga exactamente 3 páginas y que las tablas no estén cortadas.

## Revisar antes de enviar

1. `informe_ENTREGA.pdf` — Supuesto: para cumplir el máximo de 3 páginas, las figuras se acomodaron en tablas de dos columnas y se usó 11 pt con márgenes de 2 cm. — Comprobar (1 min): abre el PDF y confirma que las 6 figuras se distinguen y que ninguna tabla queda partida.
2. Repositorio — Supuesto: los scripts corren desde la raíz; en R se instalaron `ggplot2`, `dplyr` y `scales` en `~/R/library`. — Comprobar (1 min): ejecuta `python scripts/practica_barras_pastel.py` y `Rscript scripts/practica_barras_pastel.R`; ambos deben terminar sin errores y regenerar las figuras.
3. Confirmar que el archivo abre bien y que no falta ninguna pregunta del enunciado.
