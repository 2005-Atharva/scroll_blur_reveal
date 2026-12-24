import 'package:flutter/material.dart';
import 'package:scroll_blur_reveal/scroll_blur_reveal.dart';

void main() => runApp(
      const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Demo(),
      ),
    );

class Demo extends StatefulWidget {
  const Demo({super.key});

  @override
  State<Demo> createState() => _DemoState();
}

class _DemoState extends State<Demo> {
  bool animate = true;
  bool bottomEnabled = true;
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
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8F5),
      body: SafeArea(
        bottom: false,
        child: BottomBlur(
          fadeColor: const Color(0xFFF7F8F5),
          enabled: bottomEnabled,
          child: ListView(
            key: const PageStorageKey('demo-page'),
            controller: _pageController,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Animation'),
                value: animate,
                onChanged: (value) => setState(() => animate = value),
              ),
              const SizedBox(height: 24),
              BlurRevealText(
                'One package. Four ways to reveal.',
                animate: animate,
                stagger: const Duration(milliseconds: 220),
                style: const TextStyle(
                  fontSize: 42,
                  height: 1.08,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -1.6,
                ),
              ),
              const SizedBox(height: 32),
              BlurReveal(
                animate: animate,
                child: Container(
                  height: 180,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8E1F1),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  alignment: Alignment.bottomLeft,
                  child: const Text(
                    'BlurReveal(child: ...)',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'Widget.blurReveal() extension',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ).blurReveal(animate: animate),
              const SizedBox(height: 32),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Bottom blur'),
                value: bottomEnabled,
                onChanged: (value) => setState(() => bottomEnabled = value),
              ),
              Container(
                height: 220,
                decoration: BoxDecoration(
                  color: const Color(0xFFCDDAD2),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: (ListView(
                  key: const PageStorageKey('bottom-preview'),
                  controller: _previewController,
                  padding: const EdgeInsets.all(24),
                  children: const [
                    Text(
                      'BottomBlur(child: ...)',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 180),
                  ],
                )).bottomBlur(
                  enabled: bottomEnabled,
                  fadeColor: const Color(0xFFCDDAD2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
