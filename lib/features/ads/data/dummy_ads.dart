import '../domain/ad_model.dart';

final List<AdModel> dummyAds = [
  AdModel(
    id: '1',
    title: 'Tractor John Deere',
    description: 'Tractor en buen estado, ideal para finca.',
    price: 12500,
    location: 'Lugo',
    imageUrl: 'https://via.placeholder.com/600x400',
    category: 'Herramientas y maquinaria',
    createdAt: DateTime.now(),
  ),
  AdModel(
    id: '2',
    title: 'Leña seca de roble',
    description: 'Leña seca lista para usar.',
    price: 80,
    location: 'Ourense',
    imageUrl: 'https://via.placeholder.com/600x400',
    category: 'Agricultura y huerta',
    createdAt: DateTime.now(),
  ),
];
