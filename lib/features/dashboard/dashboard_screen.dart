import 'package:flutter/material.dart';
import '../../core/theme/streamly_theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedScene = 0;
  bool micEnabled = true;
  bool cameraEnabled = false;
  bool isLandscapePreview = false;
  bool isStreaming = false;

  final scenes = const ['Gaming', 'Starting Soon', 'Be Right Back'];
  final sources = [
    {'name': 'Game Capture', 'detail': 'Screen capture source', 'icon': Icons.sports_esports},
    {'name': 'Face Camera', 'detail': 'Front camera source', 'icon': Icons.camera_alt},
    {'name': 'Overlay', 'detail': 'Graphics and widgets', 'icon': Icons.layers},
  ];

  @override
  Widget build(BuildContext context) {
    final landscape = MediaQuery.orientationOf(context) == Orientation.landscape;
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.graphic_eq, color: StreamlyColors.primary),
            SizedBox(width: 9),
            Text('STREAMLY STUDIO', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.1)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: _StatusPill(label: 'READY', color: StreamlyColors.success),
          ),
        ],
      ),
      body: SafeArea(
        child: landscape
            ? _landscapeLayout()
            : _portraitLayout(),
      ),
      bottomNavigationBar: landscape ? null : NavigationBar(
        backgroundColor: StreamlyColors.surface,
        indicatorColor: StreamlyColors.primary.withValues(alpha: .22),
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: 'Studio'),
          NavigationDestination(icon: Icon(Icons.layers_outlined), label: 'Scenes'),
          NavigationDestination(icon: Icon(Icons.tune), label: 'Tools'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }

  Widget _portraitLayout() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        _buildPreview(),
        const SizedBox(height: 16),
        _buildStreamStats(),
        const SizedBox(height: 18),
        _sectionTitle('SCENES', trailing: 'Manage'),
        const SizedBox(height: 10),
        SizedBox(
          height: 76,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: scenes.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) => _SceneTile(
              title: scenes[index],
              selected: selectedScene == index,
              onTap: () => setState(() => selectedScene = index),
            ),
          ),
        ),
        const SizedBox(height: 18),
        _sectionTitle('SOURCES', trailing: '＋ Add'),
        const SizedBox(height: 10),
        ...sources.map((source) => _SourceTile(
          title: source['name'] as String,
          detail: source['detail'] as String,
          icon: source['icon'] as IconData,
          enabled: source['name'] == 'Face Camera' ? cameraEnabled : true,
          onToggle: source['name'] == 'Face Camera'
              ? (value) => setState(() => cameraEnabled = value)
              : (_) {},
        )),
        const SizedBox(height: 18),
        _sectionTitle('AUDIO MIXER', trailing: 'Configure'),
        const SizedBox(height: 10),
        _audioMixer(),
        const SizedBox(height: 20),
        _streamButton(),
      ],
    );
  }

  Widget _landscapeLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 6, child: ListView(
          padding: const EdgeInsets.all(14),
          children: [_buildPreview(), const SizedBox(height: 14), _buildStreamStats(), const SizedBox(height: 16), _streamButton()],
        )),
        Expanded(flex: 5, child: ListView(
          padding: const EdgeInsets.fromLTRB(0, 14, 14, 14),
          children: [
            _sectionTitle('SCENES'),
            const SizedBox(height: 8),
            ...List.generate(scenes.length, (i) => _SceneTile(
              title: scenes[i], selected: selectedScene == i,
              onTap: () => setState(() => selectedScene = i),
            )),
            const SizedBox(height: 14),
            _sectionTitle('SOURCES'),
            const SizedBox(height: 8),
            ...sources.map((s) => _SourceTile(
              title: s['name'] as String, detail: s['detail'] as String,
              icon: s['icon'] as IconData,
              enabled: s['name'] == 'Face Camera' ? cameraEnabled : true,
              onToggle: s['name'] == 'Face Camera' ? (v) => setState(() => cameraEnabled = v) : (_) {},
            )),
            const SizedBox(height: 14),
            _sectionTitle('AUDIO MIXER'),
            const SizedBox(height: 8),
            _audioMixer(),
          ],
        )),
      ],
    );
  }

  Widget _buildPreview() {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
            child: Row(
              children: [
                const Text('LIVE PREVIEW', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.2, color: StreamlyColors.muted)),
                const Spacer(),
                _StatusPill(label: 'PREVIEW', color: StreamlyColors.primary),
                const SizedBox(width: 8),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: () => setState(() => isLandscapePreview = !isLandscapePreview),
                  icon: Icon(isLandscapePreview ? Icons.crop_portrait : Icons.crop_landscape, color: StreamlyColors.muted),
                  tooltip: 'Toggle preview orientation',
                ),
              ],
            ),
          ),
          AspectRatio(
            aspectRatio: isLandscapePreview ? 16 / 9 : 9 / 16,
            child: Container(
              margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                  colors: [Color(0xFF29204D), Color(0xFF111124), Color(0xFF20203B)],
                ),
                border: Border.all(color: StreamlyColors.border),
              ),
              child: Stack(
                children: [
                  const Center(child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.sports_esports, size: 48, color: StreamlyColors.primary),
                      SizedBox(height: 10),
                      Text('GAME CAPTURE PREVIEW', style: TextStyle(fontSize: 11, letterSpacing: 1.1, fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text('Capture engine not connected yet', style: TextStyle(fontSize: 10, color: StreamlyColors.muted)),
                    ],
                  )),
                  Positioned(
                    left: 10, top: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                      decoration: BoxDecoration(color: Colors.black.withValues(alpha: .45), borderRadius: BorderRadius.circular(20)),
                      child: const Text('SCENE OUTPUT', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  if (cameraEnabled)
                    Positioned(
                      right: 10, bottom: 10,
                      child: Container(
                        width: 58, height: 78,
                        decoration: BoxDecoration(color: StreamlyColors.primary.withValues(alpha: .3), borderRadius: BorderRadius.circular(10), border: Border.all(color: StreamlyColors.primary)),
                        child: const Icon(Icons.person, color: Colors.white),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStreamStats() {
    return Row(children: const [
      Expanded(child: _MetricCard(icon: Icons.high_quality, label: 'QUALITY', value: '1080p')),
      SizedBox(width: 9),
      Expanded(child: _MetricCard(icon: Icons.speed, label: 'FRAME RATE', value: '30 FPS')),
      SizedBox(width: 9),
      Expanded(child: _MetricCard(icon: Icons.network_check, label: 'BITRATE', value: '4500 kbps')),
    ]);
  }

  Widget _audioMixer() {
    return Card(child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(children: [
        _AudioRow(title: 'Microphone', icon: Icons.mic, enabled: micEnabled, onToggle: () => setState(() => micEnabled = !micEnabled), level: .72),
        const Divider(height: 20, color: StreamlyColors.border),
        const _AudioRow(title: 'Game Audio', icon: Icons.volume_up, enabled: true, level: .58),
        const Divider(height: 20, color: StreamlyColors.border),
        const _AudioRow(title: 'Music', icon: Icons.music_note, enabled: true, level: .35),
      ]),
    ));
  }

  Widget _streamButton() {
    return SizedBox(
      height: 54,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: isStreaming ? StreamlyColors.accent : StreamlyColors.primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        onPressed: () => setState(() => isStreaming = !isStreaming),
        icon: Icon(isStreaming ? Icons.stop_circle_outlined : Icons.wifi_tethering),
        label: Text(isStreaming ? 'STOP PREVIEW SESSION' : 'GO LIVE  ·  SETUP REQUIRED', style: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: .5)),
      ),
    );
  }

  Widget _sectionTitle(String title, {String? trailing}) => Row(
    children: [
      Text(title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.2, color: StreamlyColors.muted)),
      const Spacer(),
      if (trailing != null) Text(trailing, style: const TextStyle(fontSize: 11, color: StreamlyColors.primary, fontWeight: FontWeight.w600)),
    ],
  );
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label, required this.color});
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(color: color.withValues(alpha: .13), borderRadius: BorderRadius.circular(30), border: Border.all(color: color.withValues(alpha: .4))),
    child: Text(label, style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: .8)),
  );
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => Card(child: Padding(
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 9),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, size: 16, color: StreamlyColors.primary),
      const SizedBox(height: 8),
      Text(label, style: const TextStyle(fontSize: 8, color: StreamlyColors.muted, fontWeight: FontWeight.bold)),
      const SizedBox(height: 3),
      FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
    ]),
  ));
}

class _SceneTile extends StatelessWidget {
  const _SceneTile({required this.title, required this.selected, required this.onTap});
  final String title;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(14),
    child: Container(
      width: 132,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: selected ? StreamlyColors.primary.withValues(alpha: .18) : StreamlyColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: selected ? StreamlyColors.primary : StreamlyColors.border, width: selected ? 1.5 : 1),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.layers, size: 17, color: selected ? StreamlyColors.primary : StreamlyColors.muted),
        const SizedBox(height: 6),
        Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
      ]),
    ),
  );
}

class _SourceTile extends StatelessWidget {
  const _SourceTile({required this.title, required this.detail, required this.icon, required this.enabled, required this.onToggle});
  final String title, detail;
  final IconData icon;
  final bool enabled;
  final ValueChanged<bool> onToggle;
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      child: Row(children: [
        Container(width: 36, height: 36, decoration: BoxDecoration(color: StreamlyColors.primary.withValues(alpha: .13), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: StreamlyColors.primary, size: 18)),
        const SizedBox(width: 11),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          Text(detail, style: const TextStyle(color: StreamlyColors.muted, fontSize: 10)),
        ])),
        Switch.adaptive(value: enabled, onChanged: onToggle, activeColor: StreamlyColors.primary),
      ]),
    ),
  );
}

class _AudioRow extends StatelessWidget {
  const _AudioRow({required this.title, required this.icon, required this.enabled, required this.level, this.onToggle});
  final String title;
  final IconData icon;
  final bool enabled;
  final double level;
  final VoidCallback? onToggle;
  @override
  Widget build(BuildContext context) => Row(children: [
    Icon(icon, color: enabled ? StreamlyColors.primary : StreamlyColors.muted, size: 18),
    const SizedBox(width: 10),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
      const SizedBox(height: 6),
      ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: level, minHeight: 5, backgroundColor: StreamlyColors.border, color: StreamlyColors.primary)),
    ])),
    if (onToggle != null) IconButton(onPressed: onToggle, icon: Icon(enabled ? Icons.mic : Icons.mic_off, size: 18, color: enabled ? StreamlyColors.success : StreamlyColors.accent)),
    if (onToggle == null) const SizedBox(width: 8),
  ]);
}
