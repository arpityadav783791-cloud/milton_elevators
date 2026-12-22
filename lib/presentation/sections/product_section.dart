import 'package:material_ui/material_ui.dart';
import 'package:milton_elevator/data/catalogue_repository.dart';
import 'package:milton_elevator/domain/catalogue_item.dart';

class ProductSection extends StatelessWidget {
  const ProductSection({
    super.key,
    required this.isMobile,
    required this.catalogueRepository,
    required this.onOpen,
  });

  final bool isMobile;
  final CatalogueRepository catalogueRepository;
  final void Function(CatalogueItem item) onOpen;

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = isMobile
        ? 1
        : (MediaQuery.sizeOf(context).width < 950 ? 2 : 3);
    final items = catalogueRepository.getItems();
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 24,
        vertical: 80,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'OUR SOLUTIONS',
                style: TextStyle(
                  color: Color(0xFF087EB9),
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Elevators for every space',
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontSize: isMobile ? 34 : 42),
              ),
              const SizedBox(height: 12),
              const Text(
                'Designed for reliable performance, smooth travel and a refined passenger experience.',
                style: TextStyle(
                  color: Color(0xFF66788A),
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 34),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: 18,
                  crossAxisSpacing: 18,
                  childAspectRatio: isMobile ? 1.18 : 1.15,
                ),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return ProductCard(item: item, onTap: () => onOpen(item));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductCard extends StatefulWidget {
  const ProductCard({super.key, required this.item, required this.onTap});

  final CatalogueItem item;
  final VoidCallback onTap;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        transform: Matrix4.translationValues(0, _hovered ? -6 : 0, 0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: _hovered
                  ? const Color(0x24087EB9)
                  : const Color(0x12000000),
              blurRadius: _hovered ? 24 : 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Image.asset(
                    widget.item.asset,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.item.title,
                              style: const TextStyle(
                                color: Color(0xFF17324D),
                                fontWeight: FontWeight.w800,
                                fontSize: 17,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              widget.item.subtitle,
                              style: const TextStyle(
                                color: Color(0xFF7A8A99),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        color: Color(0xFF087EB9),
                      ),
                    ],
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
