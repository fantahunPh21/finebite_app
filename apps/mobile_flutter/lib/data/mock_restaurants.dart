import '../models/restaurant.dart';

const mockRestaurants = <Restaurant>[
  Restaurant(
    id: 'r1',
    name: 'Castelli Restaurant',
    latitude: 9.0108,
    longitude: 38.7613,
    cuisines: ['Italian'],
    rating: 4.6,
    discountPercent: 50,
    remainingTables: 3,
  ),
  Restaurant(
    id: 'r2',
    name: 'Kategna',
    latitude: 8.9984,
    longitude: 38.7882,
    cuisines: ['Ethiopian'],
    rating: 4.4,
    discountPercent: 50,
    remainingTables: 5,
  ),
  Restaurant(
    id: 'r3',
    name: 'Yod Abyssinia',
    latitude: 8.9863,
    longitude: 38.7886,
    cuisines: ['Ethiopian'],
    rating: 4.5,
    discountPercent: 50,
    remainingTables: 2,
  ),
];


