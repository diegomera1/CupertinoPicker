import 'package:cupertino_ui/cupertino_ui.dart';

const fruits = ['Manzana', 'Mango', 'Banano', 'Naranja', 'Piña', 'Fresa'];

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: Color(0xff006756)),
    home: CupertinoPickerSample(),
  );
}

class CupertinoPickerSample extends StatefulWidget {
  const CupertinoPickerSample({super.key});

  @override
  State<CupertinoPickerSample> createState() => _CupertinoPickerState();
}

class _CupertinoPickerState extends State<CupertinoPickerSample> {
  int confirmed = 0;

  Future<void> choose() async {
    final choice = await showCupertinoModalPopup<int>(
      context: context,
      semanticsDismissible: true,
      builder: (_) => FruitSheet(initial: confirmed),
    );
    if (mounted && choice != null) setState(() => confirmed = choice);
  }

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    backgroundColor: CupertinoColors.systemGroupedBackground,
    navigationBar: const CupertinoNavigationBar(middle: Text('Mercado')),
    child: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                CupertinoIcons.bag,
                size: 56,
                color: Color(0xff188773),
              ),
              const SizedBox(height: 22),
              const Text('Fruta de la cesta'),
              const SizedBox(height: 8),
              Semantics(
                liveRegion: true,
                child: Text(
                  fruits[confirmed],
                  key: const Key('choice'),
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 26),
              CupertinoButton.filled(
                onPressed: choose,
                child: const Text('Cambiar fruta'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class FruitSheet extends StatefulWidget {
  const FruitSheet({super.key, required this.initial});
  final int initial;

  @override
  State<FruitSheet> createState() => _FruitSheetState();
}

class _FruitSheetState extends State<FruitSheet> {
  late int draft = widget.initial;
  late final wheel = FixedExtentScrollController(initialItem: draft);

  @override
  void dispose() {
    wheel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CupertinoPopupSurface(
    child: SafeArea(
      top: false,
      child: SizedBox(
        height: 300,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: CupertinoButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancelar'),
                  ),
                ),
                Flexible(
                  child: CupertinoButton(
                    onPressed: () => Navigator.pop(context, draft),
                    child: const Text('Listo'),
                  ),
                ),
              ],
            ),
            Expanded(
              child: CupertinoPicker(
                scrollController: wheel,
                itemExtent: 48,
                onSelectedItemChanged: (value) => draft = value,
                children: [
                  for (final fruit in fruits) Center(child: Text(fruit)),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
