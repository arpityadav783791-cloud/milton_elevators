import 'package:material_ui/material_ui.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({
    super.key,
    required this.isMobile,
    required this.onProducts,
    required this.onAbout,
    required this.onContact,
  });

  final bool isMobile;
  final VoidCallback onProducts;
  final VoidCallback onAbout;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 6),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF087EB9),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.elevator, color: Colors.white),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'MILTON',
                      style: TextStyle(
                        color: Color(0xFF17324D),
                        fontSize: 20,
                        height: 1,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Text(
                      'ELEVATOR',
                      style: TextStyle(
                        color: Color(0xFF087EB9),
                        fontSize: 10,
                        height: 1.4,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 3,
                      ),
                    ),
                  ],
                ),
              ),
              if (!isMobile) ...[
                TextButton(
                  onPressed: onProducts,
                  child: const Text('Products'),
                ),
                const SizedBox(width: 8),
                TextButton(onPressed: onAbout, child: const Text('About')),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: onContact,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFFF5A4F),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 18,
                    ),
                  ),
                  child: const Text('Get a quote'),
                ),
              ] else
                IconButton(
                  tooltip: 'Contact',
                  onPressed: onContact,
                  icon: const Icon(Icons.phone_outlined),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
