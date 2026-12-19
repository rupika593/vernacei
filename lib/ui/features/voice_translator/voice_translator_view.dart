import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/pending_model_panel.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/status_badge.dart';
import '../../core/widgets/surface_card.dart';
import '../../state/app_view_model.dart';

class VoiceTranslatorView extends StatefulWidget {
  const VoiceTranslatorView({super.key, required this.viewModel});

  final AppViewModel viewModel;

  @override
  State<VoiceTranslatorView> createState() => _VoiceTranslatorViewState();
}

class _VoiceTranslatorViewState extends State<VoiceTranslatorView> {
  late final TextEditingController _transcriptController;

  @override
  void initState() {
    super.initState();
    _transcriptController =
        TextEditingController(text: widget.viewModel.recognizedHindiText);
  }

  @override
  void dispose() {
    _transcriptController.dispose();
    super.dispose();
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;
    final recording = vm.isRecordingPreview;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              SectionHeader(
                title: 'Voice Translator',
                subtitle:
                    'Hands-free classroom microphone interface prepared for offline Speech-to-Text and Santali voice playback.',
                trailing: StatusBadge(
                  label: vm.isSttReady ? 'STT Ready' : 'STT Adapter Pending',
                  icon: vm.isSttReady
                      ? Icons.mic_rounded
                      : Icons.mic_off_outlined,
                  tone: vm.isSttReady ? BadgeTone.success : BadgeTone.warning,
                ),
              ),
              const SizedBox(height: 20),
              SurfaceCard(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
                child: Column(
                  children: <Widget>[
                    // Microphone visual ring
                    GestureDetector(
                      onTap: () async {
                        final msg = await vm.toggleVoiceCapture();
                        if (!mounted) return;
                        _showSnack(msg);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        width: 146,
                        height: 146,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: recording
                              ? VernacColors.errorSoft
                              : VernacColors.primarySoft,
                          border: Border.all(
                            color: recording
                                ? VernacColors.error
                                : VernacColors.cyanAccent,
                            width: 3,
                          ),
                          boxShadow: <BoxShadow>[
                            BoxShadow(
                              color: (recording
                                      ? VernacColors.error
                                      : VernacColors.primary)
                                  .withValues(alpha: 0.22),
                              blurRadius: 24,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: recording
                                    ? const <Color>[
                                        Color(0xFFDC2626),
                                        Color(0xFF991B1B),
                                      ]
                                    : const <Color>[
                                        VernacColors.cyanAccent,
                                        VernacColors.primary,
                                      ],
                              ),
                            ),
                            child: Icon(
                              recording
                                  ? Icons.stop_rounded
                                  : Icons.mic_rounded,
                              color: Colors.white,
                              size: 44,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: recording
                                ? VernacColors.error
                                : VernacColors.mutedText,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          recording
                              ? 'Recording Active'
                              : 'Idle · Tap microphone to check STT adapter',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: VernacColors.navy,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 600),
                      child: Text(
                        vm.voiceStatusMessage,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: VernacColors.slate,
                              fontSize: 13,
                            ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    _WaveformPlaceholder(active: recording),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 820;
                  final recognizedCard = _buildRecognizedCard(vm);
                  final resultCard = _buildSantaliResultCard(vm);

                  if (wide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(child: recognizedCard),
                        const SizedBox(width: 20),
                        Expanded(child: resultCard),
                      ],
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      recognizedCard,
                      const SizedBox(height: 18),
                      resultCard,
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecognizedCard(AppViewModel vm) {
    return SurfaceCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  'Recognized Hindi Text',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              const SizedBox(width: 8),
              const StatusBadge(
                label: 'Devanagari',
                tone: BadgeTone.neutral,
                dense: true,
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _transcriptController,
            minLines: 4,
            maxLines: 6,
            onChanged: vm.setRecognizedHindiTextForPreview,
            decoration: const InputDecoration(
              hintText:
                  'Live speech transcript will appear here once SpeechService is connected. '
                  'You may also type Hindi text to preview the layout.',
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: <Widget>[
              OutlinedButton.icon(
                onPressed: () async {
                  final msg = await vm.speakText(
                    text: _transcriptController.text,
                    languageCode: 'hi',
                  );
                  if (!mounted) return;
                  _showSnack(msg);
                },
                icon: const Icon(Icons.play_arrow_rounded, size: 19),
                label: const Text('Play Hindi Audio'),
              ),
              TextButton.icon(
                onPressed: () {
                  _transcriptController.clear();
                  vm.setRecognizedHindiTextForPreview('');
                },
                icon: const Icon(Icons.refresh_rounded, size: 17),
                label: const Text('Clear'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSantaliResultCard(AppViewModel vm) {
    return SurfaceCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  'Santali Translation Result',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              const StatusBadge(
                label: 'Ol Chiki',
                tone: BadgeTone.primary,
                dense: true,
              ),
            ],
          ),
          const SizedBox(height: 12),
          const PendingModelPanel(
            title: 'Voice translation output pending',
            message:
                'No fabricated Santali text or audio is generated. Connect SpeechService (STT + TTS) '
                'and TranslationService to enable end-to-end offline voice translation.',
            interfaceHint: 'SpeechService.startListening() → TranslationService.translate()',
            icon: Icons.record_voice_over_rounded,
          ),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: () async {
                    final msg = await vm.speakText(
                      text: '',
                      languageCode: 'sat',
                    );
                    if (!mounted) return;
                    _showSnack(msg);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: VernacColors.primarySoft,
                    foregroundColor: VernacColors.primaryDark,
                  ),
                  icon: const Icon(Icons.volume_up_rounded, size: 18),
                  label: const Text('Play Santali'),
                ),
              ),
              const SizedBox(width: 10),
              IconButton.outlined(
                tooltip: 'Pause / Stop playback',
                onPressed: () =>
                    _showSnack('No active audio playback in UI preview.'),
                icon: const Icon(Icons.stop_circle_outlined),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WaveformPlaceholder extends StatelessWidget {
  const _WaveformPlaceholder({required this.active});

  final bool active;

  static const List<double> _heights = <double>[
    12, 20, 14, 28, 18, 34, 22, 16, 30, 18, 24, 14, 20, 12,
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: _heights.map((height) {
        return Container(
          width: 5,
          height: height,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: active
                ? VernacColors.primary
                : VernacColors.border,
            borderRadius: BorderRadius.circular(VernacRadii.pill),
          ),
        );
      }).toList(),
    );
  }
}
