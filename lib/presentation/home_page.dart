import 'package:material_ui/material_ui.dart';
import 'package:milton_elevator/data/catalogue_repository.dart';
import 'package:milton_elevator/domain/catalogue_item.dart';
import 'package:milton_elevator/presentation/sections/about_section.dart';
import 'package:milton_elevator/presentation/sections/contact_section.dart';
import 'package:milton_elevator/presentation/sections/header_section.dart';
import 'package:milton_elevator/presentation/sections/hero_section.dart';
import 'package:milton_elevator/presentation/sections/product_section.dart';
import 'package:milton_elevator/services/link_launcher.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.catalogueRepository,
    required this.linkLauncher,
  });

  final CatalogueRepository catalogueRepository;
  final LinkLauncher linkLauncher;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _productsKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollTo(GlobalKey key) {
    final context = key.currentContext;
    if (context == null) return;
    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeInOutCubic,
    );
  }

  Future<void> _launch(String url) async {
    await widget.linkLauncher.launch(url);
  }

  void _openCatalogueItem(CatalogueItem item) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return CataloguePreview(item: item);
      },
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 700;

    return Scaffold(
      body: Column(
        children: [
          HeaderSection(
                      isMobile: isMobile,
                      onProducts: () => _scrollTo(_productsKey),
                      onAbout: () => _scrollTo(_aboutKey),
                      onContact: () => _scrollTo(_contactKey),
                    ),
          Expanded(
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      
                      HeroSection(onExplore: () => _scrollTo(_productsKey)),
                      ProductSection(
                        key: _productsKey,
                        isMobile: isMobile,
                        catalogueRepository: widget.catalogueRepository,
                        onOpen: _openCatalogueItem,
                      ),
                      AboutSection(key: _aboutKey),
                      ContactSection(key: _contactKey, onLaunch: _launch),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CataloguePreview extends StatelessWidget {
  const CataloguePreview({super.key, required this.item});

  final CatalogueItem item;

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      heightFactor: 0.92,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 12, 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      item.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF17324D),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: InteractiveViewer(
                minScale: 0.8,
                maxScale: 4,
                child: Image.asset(item.asset, fit: BoxFit.contain),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
