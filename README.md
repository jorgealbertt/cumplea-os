# NOXLA — Catálogo y etiquetas

Aplicación local para buscar productos del catálogo Stellar, preparar etiquetas de precio o código de barras e imprimirlas. El catálogo inicial proviene de los archivos entregados; `catalogo_db.js` se regenera a partir de un reporte XML de Stellar.

## Uso

1. Abra `index.html` en un navegador moderno.
2. Busque por código o descripción y agregue el producto a la cola. También puede llenar el formulario para una etiqueta manual.
3. Seleccione el modo de precio o código de barras y use **Imprimir lote**.
4. Después de exportar desde Stellar un reporte XML con nombre `INVENTARIO.xml` a `C:\Program Files (x86)\Stellar\isBUSINESS`, ejecute `actualizar_inventario.bat` y recargue la aplicación.

Si Stellar está instalado en otra ubicación, defina `STELLAR_DIR`; si el XML se guarda en otra ubicación, defina `INVENTARIO_XML` antes de ejecutar el batch. Python 3.8 o superior debe estar instalado y accesible por `py -3` o `python`.

## Datos y precios

El exportador consume los elementos `Registro` del XML, conserva los códigos como texto (incluidos ceros iniciales), descarta registros sin código/descripción y productos marcados inactivos, y calcula el precio mostrado como `Precio1` más los porcentajes `Impuesto1`–`Impuesto3`, redondeado a dos decimales. La escritura de `catalogo_db.js` es atómica: si el XML no es válido, no hay productos utilizables o se repiten códigos, el catálogo actual no se reemplaza.

El reporte HTML adjunto es una impresión detallada y grande, no el formato de importación; no se copia al repositorio. El XML de muestra tampoco se incluye: coloque el reporte exportado por Stellar en la ruta indicada. El archivo XML entregado no incluye existencia por producto; por ello la aplicación no muestra ni inventa cantidades de stock.

La interfaz usa Tailwind CSS, JsBarcode y la fuente Inter desde CDN; se requiere conexión a internet para esos recursos. Sin conexión, las funciones de catálogo y precio siguen disponibles, pero el estilo y la generación de códigos de barras pueden verse limitados.

## Archivos

- `index.html`: interfaz de búsqueda, cola, modos de etiquetas y vista de impresión.
- `catalogo_db.js`: catálogo JavaScript inicial, regenerado por el exportador.
- `exportar_inventario.py`: conversor XML→JavaScript, solo con biblioteca estándar de Python.
- `actualizar_inventario.bat`: validación de dependencias/rutas y ejecución del conversor.
- `logo-coisa.png`: logotipo utilizado en las etiquetas.

El exportador Python original no venía en los adjuntos; este proyecto incluye un conversor para el formato XML `ReporteStellar` de muestra. Confirme en Stellar que la exportación diaria realmente genere ese formato y nombre de archivo antes de automatizarlo en producción.

## Pruebas

Ejecute `python -m unittest discover -s tests -v`.
