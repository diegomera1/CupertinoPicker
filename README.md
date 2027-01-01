# Confirm a wheel selection

Study exercise · Flutter Web · [Español](README.es.md)

A Cupertino fruit picker keeps the draft choice in the modal sheet. The parent state only changes on confirmation. The sheet disposes its own scroll controller.

<img src="docs/review.png" width="255" alt="Confirm a wheel selection">

## Reproduce the review

Use Flutter 3.50.4 with Dart 3.14.4, Bash and Python 3. The first installation downloads public packages. After the checks, open [the local app](http://127.0.0.1:8070/). Stop with Control+C.

```sh
bash scripts/check.sh
python3 -m http.server 8070 --bind 127.0.0.1 --directory build/web
```

Choose Cambiar fruta, scroll to another fruit, then Cancelar. The original choice remains. Repeat and tap Listo. Reopen the sheet to see the new selection.

## Local evidence

The locked install, analyzer, 3 tests and release web build passed on 1 January 2027 UTC. Chrome loaded this demo at 390 and 1,000 CSS pixels with external requests blocked. The review covers the web target. Historical mobile platform folders have not been validated.

[lib/main.dart](lib/main.dart) · [Reselection, cancellation and narrow screens](test/widget_test.dart)

The default branch retains the original exercise. Codex assisted in updating this review branch and its tests. Data is synthetic.
