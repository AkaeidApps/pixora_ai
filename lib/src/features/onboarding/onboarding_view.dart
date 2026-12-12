import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../app.dart';
import '../../core/theme/pixora_theme.dart';
import '../../core/widgets/brand_mark.dart';
import '../auth/auth_service.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final _page = PageController();
  int _index = 0;
  final _storage = GetStorage();

  static const _slides = [
    _SlideData(
      Icons.auto_awesome_rounded,
      'Your best photos,\nmade effortless.',
      'A complete creative studio to turn everyday images into standout visuals.',
      Color(0xFFECE7FF),
      PixoraColors.purple,
    ),
    _SlideData(
      Icons.layers_rounded,
      'A cleaner canvas\nin one tap.',
      'Remove distractions, switch scenes, and let your subject take center stage.',
      Color(0xFFE4F5F0),
      Color(0xFF2D9B79),
    ),
    _SlideData(
      Icons.rocket_launch_rounded,
      'Create for every\nplace you share.',
      'Polished product shots and social-ready designs, all from one workspace.',
      Color(0xFFFFEFE5),
      Color(0xFFE48348),
    ),
  ];

  void _finish({required bool guest}) {
    _storage.write('onboarding_complete', true);
    if (guest) Get.find<AuthService>().continueAsGuest();
    Get.offAllNamed(guest ? AppRoutes.home : AppRoutes.signIn);
  }

  @override
  void dispose() {
    _page.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_index];
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, bounds) {
            final wide = bounds.maxWidth > 760;
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1120),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: wide ? 64 : 24,
                    vertical: 20,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const BrandMark(),
                          const Spacer(),
                          TextButton(
                            onPressed: () => _finish(guest: false),
                            child: const Text('Sign in'),
                          ),
                        ],
                      ),
                      Expanded(
                        child: wide
                            ? Row(
                                children: [
                                  Expanded(
                                    child: _illustration(slide, large: true),
                                  ),
                                  const SizedBox(width: 70),
                                  Expanded(child: _copy(slide, wide: true)),
                                ],
                              )
                            : Column(
                                children: [
                                  Expanded(child: _illustration(slide)),
                                  _copy(slide, wide: false),
                                ],
                              ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Row(
                            children: List.generate(
                              _slides.length,
                              (i) => AnimatedContainer(
                                duration: const Duration(milliseconds: 220),
                                margin: const EdgeInsets.only(right: 6),
                                height: 7,
                                width: i == _index ? 25 : 7,
                                decoration: BoxDecoration(
                                  color: i == _index
                                      ? PixoraColors.purple
                                      : const Color(0xFFD8D5E5),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                          const Spacer(),
                          SizedBox(
                            width: 150,
                            child: ElevatedButton(
                              onPressed: () {
                                if (_index < _slides.length - 1) {
                                  _page.nextPage(
                                    duration: const Duration(milliseconds: 350),
                                    curve: Curves.easeOutCubic,
                                  );
                                } else {
                                  _finish(guest: true);
                                }
                              },
                              child: Text(
                                _index == _slides.length - 1
                                    ? 'Start creating'
                                    : 'Continue',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _illustration(_SlideData slide, {bool large = false}) => Center(
    child: SizedBox(
      height: large ? 490 : 330,
      width: large ? 470 : double.infinity,
      child: PageView.builder(
        controller: _page,
        itemCount: _slides.length,
        onPageChanged: (value) => setState(() => _index = value),
        itemBuilder: (context, index) => _ArtCard(data: _slides[index]),
      ),
    ),
  );

  Widget _copy(_SlideData slide, {required bool wide}) => AnimatedSwitcher(
    duration: const Duration(milliseconds: 250),
    child: Column(
      key: ValueKey(_index),
      crossAxisAlignment: wide
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: PixoraColors.lavender,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'CREATE WITH PIXORA',
            style: TextStyle(
              color: PixoraColors.purple,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w800,
              fontSize: 10,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          slide.title,
          textAlign: wide ? TextAlign.left : TextAlign.center,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 410),
          child: Text(
            slide.body,
            textAlign: wide ? TextAlign.left : TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge
                ?.copyWith(color: PixoraColors.muted),
          ),
        ),
      ],
    ),
  );
}

class _ArtCard extends StatelessWidget {
  const _ArtCard({required this.data});
  final _SlideData data;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(18),
    child: Stack(
      alignment: Alignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [data.tint, Colors.white],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(36),
          ),
        ),
        Positioned(top: 35, left: 28, child: _floatIcon(Icons.image_outlined)),
        Positioned(
          bottom: 48,
          right: 28,
          child: _floatIcon(Icons.tune_rounded),
        ),
        Container(
          width: 200,
          height: 250,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: PixoraColors.ink.withValues(alpha: .12),
                blurRadius: 35,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(26),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [data.tint, Colors.white],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                ),
              ),
              Center(
                child: Container(
                  width: 122,
                  height: 160,
                  decoration: BoxDecoration(
                    color: data.accent.withValues(alpha: .12),
                    borderRadius: BorderRadius.circular(70),
                  ),
                  child: Icon(data.icon, size: 76, color: data.accent),
                ),
              ),
              Positioned(
                left: 14,
                right: 14,
                bottom: 14,
                child: Container(
                  height: 42,
                  padding: const EdgeInsets.symmetric(horizontal: 11),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.auto_awesome, size: 16, color: data.accent),
                      const SizedBox(width: 7),
                      const Text(
                        'Studio ready',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.check_circle,
                        size: 17,
                        color: PixoraColors.green,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 55,
          right: 35,
          child: Transform.rotate(
            angle: -.12,
            child: _floatChip('AI enhanced', Icons.bolt_rounded, data.accent),
          ),
        ),
      ],
    ),
  );

  Widget _floatIcon(IconData icon) => Container(
    width: 47,
    height: 47,
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: .85),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Icon(icon, color: PixoraColors.muted),
  );
  Widget _floatChip(String label, IconData icon, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
          color: color.withValues(alpha: .15),
          blurRadius: 14,
          offset: const Offset(0, 5),
        ),
      ],
    ),
    child: Row(
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
        ),
      ],
    ),
  );
}

class _SlideData {
  const _SlideData(this.icon, this.title, this.body, this.tint, this.accent);
  final IconData icon;
  final String title;
  final String body;
  final Color tint;
  final Color accent;
}
