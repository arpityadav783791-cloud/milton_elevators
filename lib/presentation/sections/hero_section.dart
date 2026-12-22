import 'package:material_ui/material_ui.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 700;
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: isMobile ? 560 : 620),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF103657), Color(0xFF087EB9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: isMobile
              ? Padding(
                  padding: const EdgeInsets.fromLTRB(24, 54, 24, 36),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HeroCopy(onExplore: onExplore),
                      const SizedBox(height: 36),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: Image.asset(
                          'lib/assets/catalogue_page_1.jpg',
                          height: 280,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      Expanded(flex: 6, child: HeroCopy(onExplore: onExplore)),
                      const SizedBox(width: 40),
                      Expanded(
                        flex: 5,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(28),
                          child: Image.asset(
                            'lib/assets/catalogue_page_1.jpg',
                            height: 520,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class HeroCopy extends StatelessWidget {
  const HeroCopy({super.key, required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white24),
          ),
          child: const Text(
            'Elevating everyday journeys',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Comfort. Safety.\nBuilt to rise.',
          style: Theme.of(context).textTheme.headlineLarge
              ?.copyWith(color: Colors.white, fontSize: 52, height: 1.05),
        ),
        const SizedBox(height: 18),
        const Text(
          'Complete elevator solutions for homes, hospitals, offices, goods movement and modern infrastructure.',
          style: TextStyle(color: Color(0xDFFFFFFF), fontSize: 17, height: 1.6),
        ),
        const SizedBox(height: 30),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: onExplore,
              icon: const Icon(Icons.grid_view_rounded),
              label: const Text('Explore products'),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFFF5A4F),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
