part of '../ged_app.dart';

class _GedFigure extends StatelessWidget {
  const _GedFigure({required this.asset, required this.description});

  final String asset;
  final String description;

  @override
  Widget build(BuildContext context) => SurfaceCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _GedImage(asset, fit: BoxFit.contain, excludeFromSemantics: true),
        TextButton.icon(
          icon: const Icon(Icons.zoom_in),
          label: Text(
            AppLocalizations.of(
              context,
            )._gedCopy('Enlarge figure', 'ပုံချဲ့ကြည့်ရန်'),
          ),
          onPressed: () {
            Navigator.of(context).push<void>(
              MaterialPageRoute(
                builder: (context) => Scaffold(
                  appBar: AppBar(leading: const CloseButton()),
                  body: SafeArea(
                    child: InteractiveViewer(
                      maxScale: 6,
                      child: SizedBox.expand(
                        child: _GedImage(
                          asset,
                          fit: BoxFit.contain,
                          semanticLabel: description,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        Material(
          type: MaterialType.transparency,
          child: ExpansionTile(
            title: Text(
              AppLocalizations.of(
                context,
              )._gedCopy('Figure description', 'ပုံအကြောင်း'),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(description),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

final _figureBytes = FutureProvider.autoDispose.family<Uint8List, String>(
  (ref, path) => ref.watch(gedSourceProvider).figure(path),
);

class _GedImage extends ConsumerWidget {
  const _GedImage(
    this.path, {
    this.fit,
    this.width,
    this.semanticLabel,
    this.excludeFromSemantics = false,
  });

  final String path;
  final BoxFit? fit;
  final double? width;
  final String? semanticLabel;
  final bool excludeFromSemantics;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = _figureBytes(path);
    return ref
        .watch(provider)
        .when(
          data: (bytes) => Image.memory(
            bytes,
            fit: fit,
            width: width,
            semanticLabel: semanticLabel,
            excludeFromSemantics: excludeFromSemantics,
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => TextButton(
            onPressed: () => ref.invalidate(provider),
            child: Text(
              AppLocalizations.of(context)._gedCopy(
                'Retry figure download',
                'ပုံကို ထပ်မံဒေါင်းလုဒ်လုပ်ပါ',
              ),
            ),
          ),
        );
  }
}
