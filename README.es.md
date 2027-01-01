# Confirmar una selección

Ejercicio de estudio · Flutter Web · [English](README.md)

Un selector de fruta mantiene la opción provisional dentro de la hoja modal. La selección de la pantalla principal cambia solo al confirmar. El controlador se libera al cerrar.

<img src="docs/review.png" width="255" alt="Confirmar una selección">

## Reproducir la revisión

Usa Flutter 3.50.4 con Dart 3.14.4, Bash y Python 3. La instalación inicial descarga dependencias públicas. Tras las pruebas, abre [la app local](http://127.0.0.1:8070/). Detén el servidor con Control+C.

```sh
bash scripts/check.sh
python3 -m http.server 8070 --bind 127.0.0.1 --directory build/web
```

Pulsa Cambiar fruta, desliza hasta otra opción y cancela. La original se conserva. Repite, pulsa Listo y vuelve a abrir la rueda para ver la nueva selección.

## Evidencia local

El 1 de enero de 2027 UTC pasaron la instalación con versiones fijadas, el análisis, las 3 pruebas y la compilación web de distribución. Chrome cargó la demo a 390 y 1.000 píxeles CSS con las solicitudes externas bloqueadas. La verificación cubre la versión web. Las carpetas móviles históricas quedan sin validar.

[lib/main.dart](lib/main.dart) · [Reselección, cancelación y pantalla estrecha](test/widget_test.dart)

La rama principal conserva el ejercicio original. Codex asistió en la actualización y las pruebas de esta rama de revisión. Los datos son ficticios.
