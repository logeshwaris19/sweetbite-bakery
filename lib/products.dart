class BakeryProduct {
  const BakeryProduct({
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    required this.description,
    required this.tag,
  });

  final String name;
  final String category;
  final int price;
  final String image;
  final String description;
  final String tag;
}

const products = <BakeryProduct>[
  BakeryProduct(
    name: 'Chocolate Cake',
    category: 'Cakes',
    price: 450,
    image:
        'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=800&q=85',
    description: 'Rich chocolate with berries',
    tag: 'Bestseller',
  ),
  BakeryProduct(
    name: 'Vanilla Cake',
    category: 'Cakes',
    price: 400,
    image:
        'https://images.unsplash.com/photo-1565958011703-44f9829ba187?auto=format&fit=crop&w=800&q=85',
    description: 'Soft vanilla and cream',
    tag: 'Popular',
  ),
  BakeryProduct(
    name: 'Red Velvet Cake',
    category: 'Cakes',
    price: 480,
    image:
        'https://images.unsplash.com/photo-1586788680434-30d324b2d46f?auto=format&fit=crop&w=800&q=85',
    description: 'Velvety layers and cream',
    tag: 'Favourite',
  ),
  BakeryProduct(
    name: 'Choco Truffle Cake',
    category: 'Cakes',
    price: 520,
    image:
        'https://images.unsplash.com/photo-1606890737304-57a1ca8a5b62?auto=format&fit=crop&w=800&q=85',
    description: 'A chocolate lover’s dream',
    tag: 'Premium',
  ),
  BakeryProduct(
    name: 'Butter Croissant',
    category: 'Pastries',
    price: 120,
    image:
        'https://images.unsplash.com/photo-1555507036-ab1f4038808a?auto=format&fit=crop&w=800&q=85',
    description: 'Flaky, buttery and fresh',
    tag: 'Fresh',
  ),
  BakeryProduct(
    name: 'Chocolate Chip Cookies',
    category: 'Cookies',
    price: 80,
    image:
        'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?auto=format&fit=crop&w=800&q=85',
    description: 'Golden cookies with chips',
    tag: 'Popular',
  ),
  BakeryProduct(
    name: 'Fudgy Brownies',
    category: 'Pastries',
    price: 100,
    image:
        'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=800&q=85',
    description: 'Rich chocolate bites',
    tag: 'Bestseller',
  ),
  BakeryProduct(
    name: 'Vanilla Cupcakes',
    category: 'Cakes',
    price: 120,
    image:
        'https://images.unsplash.com/photo-1486427944299-d1955d23e34d?auto=format&fit=crop&w=800&q=85',
    description: 'Little cakes with a swirl',
    tag: 'Party Pick',
  ),
  BakeryProduct(
    name: 'Artisan Bread',
    category: 'Bread',
    price: 150,
    image:
        'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=800&q=85',
    description: 'Freshly baked every morning',
    tag: 'Daily Fresh',
  ),
  BakeryProduct(
    name: 'Strawberry Pastry',
    category: 'Pastries',
    price: 90,
    image:
        'https://images.unsplash.com/photo-1488477181946-6428a0291777?auto=format&fit=crop&w=800&q=85',
    description: 'Light cream and strawberry',
    tag: 'Sweet Pick',
  ),
  BakeryProduct(
    name: 'Fruit Celebration Cake',
    category: 'Cakes',
    price: 550,
    image:
        'https://images.unsplash.com/photo-1464349095431-e9a21285b5f3?auto=format&fit=crop&w=800&q=85',
    description: 'A colourful celebration cake',
    tag: 'Custom',
  ),
  BakeryProduct(
    name: 'Oatmeal Cookies',
    category: 'Cookies',
    price: 70,
    image:
        'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?auto=format&fit=crop&w=800&q=85',
    description: 'Crunchy, comforting cookies',
    tag: 'Classic',
  ),
];

const galleryImages = <String>[
  'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=800&q=85',
  'https://images.unsplash.com/photo-1565958011703-44f9829ba187?auto=format&fit=crop&w=800&q=85',
  'https://images.unsplash.com/photo-1555507036-ab1f4038808a?auto=format&fit=crop&w=800&q=85',
  'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?auto=format&fit=crop&w=800&q=85',
  'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=800&q=85',
  'https://images.unsplash.com/photo-1486427944299-d1955d23e34d?auto=format&fit=crop&w=800&q=85',
  'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=800&q=85',
  'https://images.unsplash.com/photo-1495147466023-ac5c588e2e94?auto=format&fit=crop&w=800&q=85',
  'https://images.unsplash.com/photo-1551024506-0bccd828d307?auto=format&fit=crop&w=800&q=85',
  'https://images.unsplash.com/photo-1569864358642-9d1684040f43?auto=format&fit=crop&w=800&q=85',
  'https://images.unsplash.com/photo-1524351199678-941a58a3df50?auto=format&fit=crop&w=800&q=85',
];
