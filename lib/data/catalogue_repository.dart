import '../domain/catalogue_item.dart';

abstract interface class CatalogueRepository {
  List<CatalogueItem> getItems();
}

class StaticCatalogueRepository implements CatalogueRepository {
  const StaticCatalogueRepository();

  static const _items = <CatalogueItem>[
    CatalogueItem(
      title: 'Capsule Elevator',
      subtitle: '10 to 16 passengers',
      asset: 'lib/assets/catalogue_page_4.jpg',
    ),
    CatalogueItem(
      title: 'Manual Door',
      subtitle: 'Passenger elevator',
      asset: 'lib/assets/catalogue_page_5.jpg',
    ),
    CatalogueItem(
      title: 'MRL Elevator',
      subtitle: 'Machine room-less',
      asset: 'lib/assets/catalogue_page_6.jpg',
    ),
    CatalogueItem(
      title: 'Automatic Door',
      subtitle: '4 to 20 passengers',
      asset: 'lib/assets/catalogue_page_7.jpg',
    ),
    CatalogueItem(
      title: 'Hospital Elevator',
      subtitle: '15 to 26 passengers',
      asset: 'lib/assets/catalogue_page_8.jpg',
    ),
    CatalogueItem(
      title: 'Car Stacker',
      subtitle: 'Parking solutions',
      asset: 'lib/assets/catalogue_page_9.jpg',
    ),
    CatalogueItem(
      title: 'Goods Elevator',
      subtitle: '500 to 5000 kg',
      asset: 'lib/assets/catalogue_page_10.jpg',
    ),
    CatalogueItem(
      title: 'Home Elevator',
      subtitle: 'Compact and quiet',
      asset: 'lib/assets/catalogue_page_11.jpg',
    ),
    CatalogueItem(
      title: 'Hydraulic Elevator',
      subtitle: '3 to 24 passengers',
      asset: 'lib/assets/catalogue_page_12.jpg',
    ),
    CatalogueItem(
      title: 'Elevator Doors',
      subtitle: 'Manual and automatic',
      asset: 'lib/assets/catalogue_page_13.jpg',
    ),
    CatalogueItem(
      title: 'M.S. Cabins',
      subtitle: 'Durable cabin designs',
      asset: 'lib/assets/catalogue_page_14.jpg',
    ),
    CatalogueItem(
      title: 'Designer Cabins',
      subtitle: 'Silver, gold and rose gold',
      asset: 'lib/assets/catalogue_page_15.jpg',
    ),
  ];

  @override
  List<CatalogueItem> getItems() => List.unmodifiable(_items);
}
