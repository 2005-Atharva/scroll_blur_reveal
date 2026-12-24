import 'package:flutter/material.dart';
import 'package:scroll_blur_reveal/scroll_blur_reveal.dart';

void main() => runApp(const WebDemoApp());

class WebDemoApp extends StatelessWidget {
  const WebDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scroll Blur Reveal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F8F5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF315A45),
          surface: const Color(0xFFF7F8F5),
        ),
      ),
      home: const Demo(),
    );
  }
}

class Demo extends StatefulWidget {
  const Demo({super.key});

  @override
  State<Demo> createState() => _DemoState();
}

class _DemoState extends State<Demo> {
  bool textAnimation = true;
  bool widgetAnimation = true;
  bool extensionAnimation = true;
  bool bottomBlurEnabled = true;
  final ScrollController _pageController = ScrollController();
  final ScrollController _previewController = ScrollController();

  @override
  void dispose() {
    _pageController.dispose();
    _previewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFFF7F8F5);
    final horizontalPadding =
        MediaQuery.sizeOf(context).width < 600 ? 24.0 : 48.0;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: BottomBlur(
          height: 70,
          sigma: 12,
          fade: 0.75,
          fadeColor: background,
          enabled: bottomBlurEnabled,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: ListView(
                key: const PageStorageKey('demo-page'),
                controller: _pageController,
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  24,
                  horizontalPadding,
                  120,
                ),
                children: [
                  const Text(
                    'BLUR REVEAL',
                    style: TextStyle(
                      color: Color(0xFF315A45),
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const BlurRevealText(
                    'One package. Four ways to reveal.',
                    animate: true,
                    stagger: Duration(milliseconds: 220),
                    style: TextStyle(
                      color: Color(0xFF18231D),
                      fontSize: 42,
                      height: 1.08,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1.6,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Scroll through each step and switch animation on or off.',
                    style: TextStyle(
                      color: Color(0xFF667069),
                      fontSize: 17,
                      height: 1.5,
                    ),
                  ).blurReveal(delay: Duration(milliseconds: 450)),
                  const SizedBox(height: 44),
                  _StepHeader(
                    number: '01',
                    title: 'BlurRevealText',
                    subtitle: 'Text reveal · separate lines',
                    enabled: textAnimation,
                    onChanged: (value) => setState(() => textAnimation = value),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 190,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDDE9DF),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    alignment: Alignment.bottomLeft,
                    child: BlurRevealText(
                      'Stories arrive\nline by line.',
                      animate: textAnimation,
                      stagger: const Duration(milliseconds: 300),
                      style: const TextStyle(
                        color: Color(0xFF18231D),
                        fontSize: 30,
                        height: 1.15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 38),
                  _StepHeader(
                    number: '02',
                    title: 'BlurReveal(child: ...)',
                    subtitle: 'Whole widget · blur, fade, and slide',
                    enabled: widgetAnimation,
                    onChanged: (value) =>
                        setState(() => widgetAnimation = value),
                  ),
                  const SizedBox(height: 16),
                  BlurReveal(
                    animate: widgetAnimation,
                    duration: const Duration(milliseconds: 850),
                    sigma: 18,
                    offset: 36,
                    child: Container(
                      height: 190,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8E1F1),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(
                            Icons.grid_view_rounded,
                            size: 34,
                            color: Color(0xFF315A45),
                          ),
                          Text(
                            'The complete card blurs and slides into place.',
                            style: TextStyle(
                              color: Color(0xFF18231D),
                              fontSize: 24,
                              height: 1.2,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 38),
                  _StepHeader(
                    number: '03',
                    title: 'Extension .blurReveal()',
                    subtitle: 'Quick syntax · reveal one widget',
                    enabled: extensionAnimation,
                    onChanged: (value) =>
                        setState(() => extensionAnimation = value),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 190,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1E3CE),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    alignment: Alignment.bottomLeft,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF18231D),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            '.blurReveal()',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ).blurReveal(animate: extensionAnimation),
                        const SizedBox(height: 18),
                        const Text(
                          'One line wraps any widget.',
                          style: TextStyle(
                            color: Color(0xFF18231D),
                            fontSize: 24,
                            height: 1.2,
                            fontWeight: FontWeight.w700,
                          ),
                        ).blurReveal(
                          animate: extensionAnimation,
                          delay: const Duration(milliseconds: 240),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 38),
                  _StepHeader(
                    number: '04',
                    title: 'BottomBlur / bottomBlur',
                    subtitle: 'Bottom-edge shader · scrollable preview',
                    enabled: bottomBlurEnabled,
                    onChanged: (value) =>
                        setState(() => bottomBlurEnabled = value),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 230,
                    decoration: BoxDecoration(
                      color: const Color(0xFFCDDAD2),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: (ListView(
                      key: const PageStorageKey('bottom-blur-preview'),
                      controller: _previewController,
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 72),
                      physics: const BouncingScrollPhysics(),
                      children: const [
                        Text(
                          'The bottom edge fades and blurs as content reaches it.',
                          style: TextStyle(
                            color: Color(0xFF18231D),
                            fontSize: 24,
                            height: 1.25,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 28),
                        Text(
                          'Keep scrolling inside this panel.',
                          style: TextStyle(
                            color: Color(0xFF667069),
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 120),
                      ],
                    )).bottomBlur(
                      height: 72,
                      sigma: 10,
                      fade: 0.8,
                      fadeColor: const Color(0xFFCDDAD2),
                      enabled: bottomBlurEnabled,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StepHeader extends StatelessWidget {
  const _StepHeader({
    required this.number,
    required this.title,
    required this.subtitle,
    required this.enabled,
    required this.onChanged,
  });

  final String number;
  final String title;
  final String subtitle;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          number,
          style: const TextStyle(
            color: Color(0xFF8A948E),
            fontSize: 12,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF18231D),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Color(0xFF667069),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        Text(
          enabled ? 'ON' : 'OFF',
          style: const TextStyle(
            color: Color(0xFF667069),
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(width: 8),
        Switch.adaptive(value: enabled, onChanged: onChanged),
      ],
    );
  }
}
