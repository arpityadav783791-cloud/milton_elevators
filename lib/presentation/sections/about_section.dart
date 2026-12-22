import 'package:material_ui/material_ui.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 700;
    return Container(
      width: double.infinity,
      color: const Color(0xFFEAF4FA),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 24,
        vertical: 72,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: isMobile
              ? const Column(
                  children: [AboutCopy(), SizedBox(height: 30), AboutStats()],
                )
              : const Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 7, child: AboutCopy()),
                    SizedBox(width: 60),
                    Expanded(flex: 5, child: AboutStats()),
                  ],
                ),
        ),
      ),
    );
  }
}

class AboutCopy extends StatelessWidget {
  const AboutCopy({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ABOUT MILTON',
          style: TextStyle(
            color: Color(0xFF087EB9),
            fontWeight: FontWeight.w800,
            letterSpacing: 2,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Engineering movement\nwith confidence.',
          style: TextStyle(
            color: Color(0xFF17324D),
            fontSize: 42,
            height: 1.12,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 18),
        Text(
          'Milton Elevator is focused on safe, dependable and timely elevator solutions. From planning and installation to servicing and modernisation, our team supports every stage of the journey.',
          style: TextStyle(color: Color(0xFF5E7182), fontSize: 16, height: 1.7),
        ),
      ],
    );
  }
}

class AboutStats extends StatelessWidget {
  const AboutStats({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1,
      physics: const NeverScrollableScrollPhysics(),
      children: const [
        StatCard(value: '10+', label: 'Elevator types'),
        StatCard(value: '5000', label: 'kg goods capacity'),
        StatCard(value: '24/7', label: 'Service support'),
        StatCard(value: 'ISO', label: '9001 certified'),
      ],
    );
  }
}

class StatCard extends StatelessWidget {
  const StatCard({super.key, required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF087EB9),
              fontSize: 24,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Color(0xFF657887))),
        ],
      ),
    );
  }
}
