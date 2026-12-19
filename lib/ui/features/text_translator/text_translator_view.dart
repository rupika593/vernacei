import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/pending_model_panel.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/status_badge.dart';
import '../../core/widgets/surface_card.dart';
import '../../state/app_view_model.dart';

class TextTranslatorView extends StatefulWidget {
  const TextTranslatorView({super.key, required this.viewModel});

  final AppViewModel viewModel;

  @override
  State<TextTranslatorView> createState() => _TextTranslatorViewState();
}

class _TextTranslatorViewState extends State<TextTranslatorView> {
  late final TextEditingController _controller;

  static const List<String> _sampleHindiPhrases = <String>[
    'सुप्रभात बच्चों, अपनी पुस्तकें खोलिए।',
    'हमें स्वच्छ पानी पीना चाहिए।',
    'आज हम गिनती का अभ्यास करेंगे।',
  ];

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.viewModel.translatorInput);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _handleTranslate() async {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      _showMessage('Please enter Hindi text first.');
      return;
    }
    widget.viewModel.updateTranslatorInput(text);
    final result = await widget.viewModel.translateCurrentInput();
    if (!mounted || result == null) return;
    _showMessage(
      result.translatedText == null
          ? 'Draft recorded. No offline Santali model is connected yet.'
          : 'Translation completed.',
    );
  }

  Future<void> _handleCopy() async {
    final verifiedOutput = widget.viewModel.lastTranslationResult?.translatedText;
    final textToCopy = verifiedOutput ?? _controller.text.trim();
    if (textToCopy.isEmpty) {
      _showMessage('Nothing to copy yet.');
      return;
    }
    await Clipboard.setData(ClipboardData(text: textToCopy));
    if (!mounted) return;
    _showMessage(
      verifiedOutput != null
          ? 'Copied verified Santali output to clipboard.'
          : 'Copied source Hindi text (Santali output pending offline model).',
    );
  }

  Future<void> _handleSpeak({required bool target}) async {
    final text = target
        ? (widget.viewModel.lastTranslationResult?.translatedText ?? '').trim()
        : _controller.text.trim();
    final rawLang = target
        ? widget.viewModel.languagePair.targetCode
        : widget.viewModel.languagePair.sourceCode;

    if (!target && text.isEmpty) {
      _showMessage('Please enter a Hindi sentence to play audio.');
      return;
    }

    final lang = rawLang == 'hi' ? 'hi-IN' : rawLang;
    final message = await widget.viewModel.speakText(
      text: text,
      languageCode: lang,
    );
    if (!mounted) return;
    _showMessage(message);
  }

  Future<void> _handleSave() async {
    widget.viewModel.updateTranslatorInput(_controller.text);
    final msg = await widget.viewModel.saveCurrentTranslationDraft();
    if (!mounted) return;
    _showMessage(msg);
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;
    final pair = vm.languagePair;
    final result = vm.lastTranslationResult;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              SectionHeader(
                title: 'Text Translator',
                subtitle:
                    'Compose classroom sentences in Hindi and prepare verified Santali (Ol Chiki) translations offline.',
                trailing: Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    StatusBadge(
                      label: pair.displayLabel,
                      icon: Icons.swap_horiz_rounded,
                      tone: BadgeTone.primary,
                    ),
                    OutlinedButton.icon(
                      onPressed: vm.swapLanguagePair,
                      icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                      label: const Text('Swap'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 860;
                  final inputCard = _buildInputCard(vm, pair.sourceName, pair.sourceScript);
                  final outputCard = _buildOutputCard(vm, pair.targetName, pair.targetScript, result?.translatedText);

                  if (wide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(child: inputCard),
                        const SizedBox(width: 20),
                        Expanded(child: outputCard),
                      ],
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      inputCard,
                      const SizedBox(height: 18),
                      outputCard,
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),
              SurfaceCard(
                padding: const EdgeInsets.all(18),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    const Icon(
                      Icons.tips_and_updates_outlined,
                      size: 18,
                      color: VernacColors.primary,
                    ),
                    Text(
                      'Sample Hindi classroom prompts:',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    for (final phrase in _sampleHindiPhrases)
                      ActionChip(
                        label: Text(phrase),
                        onPressed: () {
                          _controller.text = phrase;
                          vm.updateTranslatorInput(phrase);
                        },
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputCard(AppViewModel vm, String langName, String script) {
    return SurfaceCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      '$langName Input',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    StatusBadge(
                      label: script,
                      tone: BadgeTone.neutral,
                      dense: true,
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Play source audio',
                onPressed: () => _handleSpeak(target: false),
                icon: const Icon(Icons.volume_up_rounded),
                color: VernacColors.primary,
              ),
              if (_controller.text.isNotEmpty)
                IconButton(
                  tooltip: 'Clear input',
                  onPressed: () {
                    _controller.clear();
                    vm.updateTranslatorInput('');
                  },
                  icon: const Icon(Icons.clear_rounded),
                ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            minLines: 7,
            maxLines: 10,
            onChanged: vm.updateTranslatorInput,
            style: const TextStyle(
              fontSize: 16,
              height: 1.55,
              color: VernacColors.navy,
            ),
            decoration: InputDecoration(
              hintText:
                  'यहाँ हिंदी वाक्य लिखें या पेस्ट करें...\n(Type or paste a Hindi classroom sentence here)',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              FilledButton.icon(
                onPressed: vm.isTranslating ? null : _handleTranslate,
                icon: vm.isTranslating
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.translate_rounded, size: 18),
                label: Text(vm.isTranslating ? 'Checking...' : 'Translate'),
              ),
              Text(
                '${_controller.text.trim().length} characters',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOutputCard(
    AppViewModel vm,
    String langName,
    String script,
    String? verifiedOutput,
  ) {
    final result = vm.lastTranslationResult;

    return SurfaceCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      '$langName Output',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    StatusBadge(
                      label: script,
                      tone: BadgeTone.primary,
                      dense: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (verifiedOutput != null)
            Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 170),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: VernacColors.primarySoft.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(VernacRadii.md),
                border: Border.all(color: const Color(0xFFB5DEE2)),
              ),
              child: SelectableText(
                verifiedOutput,
                style: const TextStyle(
                  fontSize: 18,
                  height: 1.6,
                  color: VernacColors.navy,
                ),
              ),
            )
          else
            PendingModelPanel(
              title: '$langName ($script) translation not generated',
              message: result?.message ??
                  'To preserve linguistic accuracy, VERNACAI never invents Santali translations. '
                      'Connect a verified offline model or dictionary pack to populate this panel.',
              interfaceHint: 'TranslationService.translate(text, pair)',
              icon: Icons.translate_rounded,
            ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: <Widget>[
              OutlinedButton.icon(
                onPressed: _handleCopy,
                icon: const Icon(Icons.copy_rounded, size: 17),
                label: const Text('Copy'),
              ),
              OutlinedButton.icon(
                onPressed: () => _handleSpeak(target: true),
                icon: const Icon(Icons.volume_up_rounded, size: 17),
                label: const Text('Audio Playback'),
              ),
              FilledButton.tonalIcon(
                onPressed: _handleSave,
                style: FilledButton.styleFrom(
                  backgroundColor: VernacColors.primarySoft,
                  foregroundColor: VernacColors.primaryDark,
                ),
                icon: const Icon(Icons.bookmark_add_outlined, size: 18),
                label: const Text('Save Translation'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
