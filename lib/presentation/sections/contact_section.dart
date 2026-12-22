import 'package:material_ui/material_ui.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key, required this.onLaunch});

  final Future<void> Function(String url) onLaunch;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 700;
    return Container(
      width: double.infinity,
      color: const Color(0xFF17324D),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 24,
        vertical: 64,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ContactCopy(),
                    const SizedBox(height: 28),
                    ContactActions(onLaunch: onLaunch),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Expanded(flex: 7, child: ContactCopy()),
                    const SizedBox(width: 40),
                    Expanded(
                      flex: 5,
                      child: ContactActions(onLaunch: onLaunch),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class ContactCopy extends StatelessWidget {
  const ContactCopy({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'LET’S TALK',
          style: TextStyle(
            color: Color(0xFF65C8F2),
            fontWeight: FontWeight.w800,
            letterSpacing: 2,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Plan your next elevator project.',
          style: TextStyle(
            color: Colors.white,
            fontSize: 38,
            height: 1.15,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 12),
        Text(
          'Plot No. 73, Patparganj Industrial Area, Delhi-110092',
          style: TextStyle(color: Color(0xDFFFFFFF), height: 1.5),
        ),
      ],
    );
  }
}

class ContactActions extends StatelessWidget {
  const ContactActions({super.key, required this.onLaunch});

  final Future<void> Function(String url) onLaunch;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          onPressed: () => onLaunch('tel:+918683000611'),
          icon: const Icon(Icons.phone),
          label: const Text('+91 8683000611'),
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFFFF5A4F),
            padding: const EdgeInsets.symmetric(vertical: 18),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => onLaunch('mailto:sales@miltonelevator.com'),
          icon: const Icon(Icons.email_outlined),
          label: const Text('sales@miltonelevator.com'),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: const BorderSide(color: Color(0x66FFFFFF)),
            padding: const EdgeInsets.symmetric(vertical: 18),
          ),
        ),
      ],
    );
  }
}
