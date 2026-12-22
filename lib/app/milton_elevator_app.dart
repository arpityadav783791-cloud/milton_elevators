import 'package:material_ui/material_ui.dart';
import 'package:milton_elevator/data/catalogue_repository.dart';
import 'package:milton_elevator/presentation/home_page.dart';
import 'package:milton_elevator/services/link_launcher.dart';

class MiltonElevatorApp extends StatelessWidget {
  const MiltonElevatorApp({
    super.key,
    this.catalogueRepository = const StaticCatalogueRepository(),
    this.linkLauncher = const UrlLinkLauncher(),
  });

  final CatalogueRepository catalogueRepository;
  final LinkLauncher linkLauncher;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Milton Elevator',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087EB9),
          primary: const Color(0xFF087EB9),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F9FC),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontWeight: FontWeight.w800,
            color: Color(0xFF17324D),
          ),
          headlineMedium: TextStyle(
            fontWeight: FontWeight.w800,
            color: Color(0xFF17324D),
          ),
        ),
      ),
      home: HomePage(
        catalogueRepository: catalogueRepository,
        linkLauncher: linkLauncher,
      ),
    );
  }
}
