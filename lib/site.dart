import 'package:flutter/material.dart';

import 'products.dart';
import 'store.dart';

const _pageRoutes = <String, String>{
  'Home': '/',
  'About': '/about',
  'Menu': '/menu',
  'Gallery': '/gallery',
  'Contact': '/contact',
};

const _chocolate = Color(0xFF211510);
const _gold = Color(0xFFEFBD7E);
const _muted = Color(0xFF80685A);

class SiteScaffold extends StatelessWidget {
  const SiteScaffold({super.key, required this.store, required this.route});

  final BakeryStore store;
  final String route;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 76,
        titleSpacing: 20,
        title: InkWell(
          onTap: () => Navigator.pushNamed(context, '/'),
          child: const _Brand(),
        ),
        actions: [
          if (wide)
            ..._pageRoutes.entries.map(
              (entry) => TextButton(
                onPressed: () => Navigator.pushNamed(context, entry.value),
                style: TextButton.styleFrom(
                  foregroundColor: route == entry.value
                      ? _gold
                      : const Color(0xFFF6E8D8),
                ),
                child: Text(entry.key),
              ),
            ),
          IconButton(
            tooltip: store.isDarkMode
                ? 'Switch to light mode'
                : 'Switch to dark mode',
            onPressed: () => _run(context, store.toggleTheme()),
            icon: Icon(store.isDarkMode ? Icons.light_mode : Icons.dark_mode),
          ),
          IconButton(
            tooltip: 'Shopping cart',
            onPressed: () => Navigator.pushNamed(context, '/cart'),
            icon: _CartIcon(count: store.cartCount),
          ),
          if (!wide)
            Builder(
              builder: (context) => IconButton(
                tooltip: 'Open navigation menu',
                onPressed: () => Scaffold.of(context).openDrawer(),
                icon: const Icon(Icons.menu),
              ),
            ),
          const SizedBox(width: 8),
        ],
      ),
      drawer: wide ? null : _navigationDrawer(context),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(children: [_pageContent(context), const _SiteFooter()]),
        ),
      ),
    );
  }

  Widget _pageContent(BuildContext context) {
    switch (route) {
      case '/about':
        return const _AboutPage();
      case '/menu':
        return _MenuPage(store: store);
      case '/gallery':
        return const _GalleryPage();
      case '/contact':
        return const _ContactPage();
      case '/cart':
        return _CartPage(store: store);
      case '/':
      default:
        return _HomePage(store: store);
    }
  }

  Widget _navigationDrawer(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 12),
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: _Brand(darkText: true),
            ),
            ..._pageRoutes.entries.map(
              (entry) => ListTile(
                leading: Icon(_routeIcon(entry.value)),
                title: Text(entry.key),
                selected: route == entry.value,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, entry.value);
                },
              ),
            ),
            ListTile(
              leading: const Icon(Icons.shopping_bag_outlined),
              title: const Text('Shopping cart'),
              trailing: store.cartCount == 0
                  ? null
                  : Text('${store.cartCount}'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/cart');
              },
            ),
          ],
        ),
      ),
    );
  }
}

void _run(BuildContext context, Future<void> action) {
  action.catchError((Object error) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save your change: $error')),
      );
    }
  });
}

IconData _routeIcon(String route) {
  switch (route) {
    case '/about':
      return Icons.favorite_border;
    case '/menu':
      return Icons.restaurant_menu;
    case '/gallery':
      return Icons.photo_library_outlined;
    case '/contact':
      return Icons.mail_outline;
    default:
      return Icons.home_outlined;
  }
}

class _Brand extends StatelessWidget {
  const _Brand({this.darkText = false});

  final bool darkText;

  @override
  Widget build(BuildContext context) {
    final color = darkText
        ? Theme.of(context).colorScheme.onSurface
        : const Color(0xFFFFFAF4);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.cake_outlined, color: _gold, size: 30),
        const SizedBox(width: 9),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'SweetBite',
                style: TextStyle(
                  color: color,
                  fontFamily: 'Georgia',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Freshly Baked Happiness',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: darkText ? _muted : const Color(0xFFD7C1A9),
                  fontSize: 10,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CartIcon extends StatelessWidget {
  const _CartIcon({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        const Icon(Icons.shopping_bag_outlined),
        if (count > 0)
          Positioned(
            right: -9,
            top: -8,
            child: Container(
              constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
              padding: const EdgeInsets.symmetric(horizontal: 4),
              decoration: const BoxDecoration(
                color: _gold,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                '$count',
                style: const TextStyle(
                  color: _chocolate,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _HomePage extends StatelessWidget {
  const _HomePage({required this.store});

  final BakeryStore store;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _HeroBanner(),
        const _FeatureStrip(),
        _Section(
          eyebrow: 'OUR FAVOURITES',
          title: 'Popular This Week',
          subtitle: 'Our most loved treats, baked fresh every day.',
          trailing: TextButton(
            onPressed: () => Navigator.pushNamed(context, '/menu'),
            child: const Text('View all products  →'),
          ),
          child: _ProductGrid(
            products: products.take(4).toList(),
            store: store,
          ),
        ),
        const _CallToAction(),
      ],
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return SizedBox(
      height: width < 600 ? 470 : 520,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            products.first.image,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const ColoredBox(color: _chocolate),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xEE120B07),
                  Color(0xA6120B07),
                  Color(0x22120B07),
                ],
              ),
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: 540,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _Eyebrow('WELCOME TO SWEETBITE'),
                        const SizedBox(height: 14),
                        Text.rich(
                          TextSpan(
                            text: 'Freshly Baked\nwith ',
                            children: const [
                              TextSpan(
                                text: 'Love',
                                style: TextStyle(color: _gold),
                              ),
                            ],
                          ),
                          style: const TextStyle(
                            color: Colors.white,
                            fontFamily: 'Georgia',
                            fontSize: 58,
                            height: 1.08,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Premium cakes, pastries, cookies and more. '
                          'Made with the finest ingredients for your special moments.',
                          style: TextStyle(
                            color: Color(0xFFEEE2D5),
                            fontSize: 15,
                            height: 1.65,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            FilledButton.icon(
                              onPressed: () =>
                                  Navigator.pushNamed(context, '/menu'),
                              icon: const Icon(Icons.north_east),
                              label: const Text('Order Now'),
                            ),
                            OutlinedButton.icon(
                              onPressed: () =>
                                  Navigator.pushNamed(context, '/menu'),
                              icon: const Icon(Icons.arrow_forward),
                              label: const Text('View Menu'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: const BorderSide(color: Colors.white70),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureStrip extends StatelessWidget {
  const _FeatureStrip();

  static const features = <(IconData, String, String)>[
    (Icons.eco_outlined, 'Fresh Ingredients', 'Always'),
    (Icons.favorite_border, 'Homemade', 'With Love'),
    (Icons.star_border, 'Premium Quality', '& Taste'),
    (Icons.local_shipping_outlined, 'Fast & Safe', 'Delivery'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Theme.of(context).colorScheme.surface,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth < 600 ? 2 : 4;
              return Wrap(
                children: features.map((feature) {
                  return SizedBox(
                    width: constraints.maxWidth / columns,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 10,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(feature.$1, color: const Color(0xFFB77A48)),
                          const SizedBox(width: 9),
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  feature.$2,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  feature.$3,
                                  style: const TextStyle(
                                    color: _muted,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.eyebrow,
    required this.title,
    this.subtitle,
    required this.child,
    this.trailing,
  });

  final String eyebrow;
  final String title;
  final String? subtitle;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return _PageWidth(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 58),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Eyebrow(eyebrow, dark: true),
                      const SizedBox(height: 7),
                      Text(
                        title,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontFamily: 'Georgia'),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 6),
                        Text(subtitle!, style: const TextStyle(color: _muted)),
                      ],
                    ],
                  ),
                ),
                ?trailing,
              ],
            ),
            const SizedBox(height: 24),
            child,
          ],
        ),
      ),
    );
  }
}

class _ProductGrid extends StatelessWidget {
  const _ProductGrid({required this.products, required this.store});

  final List<BakeryProduct> products;
  final BakeryStore store;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 1000
            ? 4
            : constraints.maxWidth >= 700
            ? 3
            : constraints.maxWidth >= 450
            ? 2
            : 1;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: columns == 1 ? 1.0 : 0.72,
          ),
          itemBuilder: (context, index) =>
              _ProductCard(product: products[index], store: store),
        );
      },
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product, required this.store});

  final BakeryProduct product;
  final BakeryStore store;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(9),
        side: BorderSide(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                _NetworkImage(product.image),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Chip(
                    label: Text(product.tag),
                    visualDensity: VisualDensity.compact,
                    backgroundColor: _gold,
                    labelStyle: const TextStyle(
                      color: _chocolate,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Positioned(
                  right: 8,
                  bottom: 8,
                  child: IconButton.filled(
                    tooltip: 'Add ${product.name} to cart',
                    onPressed: () => _run(context, store.addToCart(product)),
                    icon: const Icon(Icons.add_shopping_cart),
                    style: IconButton.styleFrom(
                      backgroundColor: colors.surface,
                      foregroundColor: colors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Georgia',
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  product.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: _muted, fontSize: 12),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '₹${product.price}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Flexible(
                      child: FilledButton(
                        onPressed: () =>
                            _run(context, store.addToCart(product)),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                        ),
                        child: const FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text('Add to Cart'),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NetworkImage extends StatelessWidget {
  const _NetworkImage(this.url);

  final String url;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return const Center(child: CircularProgressIndicator(strokeWidth: 2));
      },
      errorBuilder: (context, error, stackTrace) => ColoredBox(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: const Center(child: Icon(Icons.image_not_supported_outlined)),
      ),
    );
  }
}

class _CallToAction extends StatelessWidget {
  const _CallToAction();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: _chocolate,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        children: [
          const _Eyebrow('MAKE IT MEMORABLE'),
          const SizedBox(height: 10),
          const Text(
            'Sweet Moments,\nMade Here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Georgia',
              fontSize: 40,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Celebrate your special day with a cake made just for you.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFFE5D8CA)),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => Navigator.pushNamed(context, '/contact'),
            child: const Text('Order a Custom Cake  →'),
          ),
        ],
      ),
    );
  }
}

class _AboutPage extends StatelessWidget {
  const _AboutPage();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _PageHero(
          eyebrow: 'THE HEART BEHIND EVERY BITE',
          title: 'Our Story',
          subtitle: 'Our story, our passion, our bakery.',
        ),
        _PageWidth(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 60),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final image = ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    height: 390,
                    width: double.infinity,
                    child: _NetworkImage(
                      'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?auto=format&fit=crop&w=900&q=85',
                    ),
                  ),
                );
                final story = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _Eyebrow('OUR STORY', dark: true),
                    const SizedBox(height: 8),
                    Text(
                      'Welcome to SweetBite',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(fontFamily: 'Georgia'),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'We believe every bite tells a story. Our journey began '
                      'with a simple dream: bringing happiness through freshly '
                      'baked, delicious treats.',
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'We use quality ingredients, traditional recipes and a '
                      'lot of love to create cakes, pastries and cookies for '
                      'life’s sweetest moments.',
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: () => Navigator.pushNamed(context, '/menu'),
                      child: const Text('Explore Our Menu  →'),
                    ),
                  ],
                );

                if (constraints.maxWidth < 760) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [image, const SizedBox(height: 28), story],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(child: image),
                    const SizedBox(width: 50),
                    Expanded(child: story),
                  ],
                );
              },
            ),
          ),
        ),
        _Section(
          eyebrow: 'WHAT MAKES US SPECIAL',
          title: 'Made with love. Shared with joy.',
          child: LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 800 ? 4 : 2;
              const values = <(IconData, String, String)>[
                (
                  Icons.favorite_border,
                  'Made With Love',
                  'Prepared with care and passion.',
                ),
                (
                  Icons.workspace_premium_outlined,
                  'Quality First',
                  'Quality ingredients in every bite.',
                ),
                (
                  Icons.palette_outlined,
                  'Creative Designs',
                  'Custom creations for special days.',
                ),
                (
                  Icons.people_outline,
                  'Our Community',
                  'Part of your happy memories.',
                ),
              ];
              return GridView.count(
                crossAxisCount: columns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.2,
                children: values
                    .map(
                      (value) => Card(
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                value.$1,
                                color: const Color(0xFFB77A48),
                                size: 30,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                value.$2,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontFamily: 'Georgia',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(value.$3, textAlign: TextAlign.center),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ),
        const _StatsStrip(),
      ],
    );
  }
}

class _StatsStrip extends StatelessWidget {
  const _StatsStrip();

  @override
  Widget build(BuildContext context) {
    const stats = <(String, String)>[
      ('10+', 'Years Experience'),
      ('5K+', 'Happy Customers'),
      ('100+', 'Cake Designs'),
      ('4.9', 'Customer Rating'),
    ];
    return Container(
      width: double.infinity,
      color: const Color(0xFF241712),
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
      child: Wrap(
        alignment: WrapAlignment.spaceEvenly,
        runSpacing: 18,
        children: stats
            .map(
              (stat) => SizedBox(
                width: 180,
                child: Column(
                  children: [
                    Text(
                      stat.$1,
                      style: const TextStyle(
                        color: _gold,
                        fontFamily: 'Georgia',
                        fontSize: 32,
                      ),
                    ),
                    Text(
                      stat.$2.toUpperCase(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFFE5D8CA),
                        fontSize: 10,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _MenuPage extends StatefulWidget {
  const _MenuPage({required this.store});

  final BakeryStore store;

  @override
  State<_MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<_MenuPage> {
  String _category = 'All';

  @override
  Widget build(BuildContext context) {
    final filtered = _category == 'All'
        ? products
        : products.where((product) => product.category == _category).toList();
    const categories = ['All', 'Cakes', 'Pastries', 'Cookies', 'Bread'];

    return Column(
      children: [
        const _PageHero(
          eyebrow: 'BAKED FRESH EVERY DAY',
          title: 'Our Menu',
          subtitle: 'Delicious creations for every occasion.',
        ),
        _PageWidth(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 48),
            child: Column(
              children: [
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: categories
                      .map(
                        (category) => ChoiceChip(
                          label: Text(category),
                          selected: _category == category,
                          onSelected: (_) =>
                              setState(() => _category = category),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 28),
                _ProductGrid(products: filtered, store: widget.store),
              ],
            ),
          ),
        ),
        const _FeatureStrip(),
      ],
    );
  }
}

class _GalleryPage extends StatelessWidget {
  const _GalleryPage();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _PageHero(
          eyebrow: 'A LITTLE VISUAL SWEETNESS',
          title: 'Our Gallery',
          subtitle: 'A glimpse of our delicious creations.',
        ),
        _PageWidth(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 48),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth > 900
                    ? 4
                    : constraints.maxWidth > 600
                    ? 3
                    : 2;
                return Column(
                  children: [
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: galleryImages.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1,
                      ),
                      itemBuilder: (context, index) => ClipRRect(
                        borderRadius: BorderRadius.circular(7),
                        child: _NetworkImage(galleryImages[index]),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      '— Good Food Brings People Together —',
                      style: TextStyle(
                        color: _muted,
                        fontFamily: 'Georgia',
                        fontStyle: FontStyle.italic,
                        fontSize: 18,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _ContactPage extends StatelessWidget {
  const _ContactPage();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _PageHero(
          eyebrow: 'WE’D LOVE TO HEAR FROM YOU',
          title: 'Contact Us',
          subtitle: 'We’re here to make your celebrations sweeter.',
        ),
        _PageWidth(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 52),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final details = const _ContactDetails();
                final form = const _ContactForm();
                if (constraints.maxWidth < 760) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [details, SizedBox(height: 28), form],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: details),
                    SizedBox(width: 44),
                    Expanded(child: form),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _ContactDetails extends StatelessWidget {
  const _ContactDetails();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Eyebrow('GET IN TOUCH', dark: true),
        const SizedBox(height: 8),
        Text(
          'Let’s talk about\nsomething sweet.',
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontFamily: 'Georgia'),
        ),
        const SizedBox(height: 10),
        const Text(
          'Have a question, suggestion or special request? Reach out to us.',
        ),
        const SizedBox(height: 22),
        const _ContactItem(
          icon: Icons.location_on_outlined,
          title: 'Our Location',
          detail: 'Coimbatore, Tamil Nadu',
        ),
        const _ContactItem(
          icon: Icons.phone_outlined,
          title: 'Phone',
          detail: '+91 98765 43210',
        ),
        const _ContactItem(
          icon: Icons.email_outlined,
          title: 'Email',
          detail: 'hello@sweetbite.com',
        ),
        const _ContactItem(
          icon: Icons.access_time,
          title: 'Working Hours',
          detail: 'Mon–Sat: 9 AM–9 PM\nSunday: 10 AM–6 PM',
        ),
      ],
    );
  }
}

class _ContactItem extends StatelessWidget {
  const _ContactItem({
    required this.icon,
    required this.title,
    required this.detail,
  });

  final IconData icon;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: Theme.of(
              context,
            ).colorScheme.surfaceContainerHighest,
            foregroundColor: const Color(0xFF9A6035),
            child: Icon(icon),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(detail, style: const TextStyle(color: _muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactForm extends StatefulWidget {
  const _ContactForm();

  @override
  State<_ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  final _formKey = GlobalKey<FormState>();
  String _occasion = '';

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _Eyebrow('SEND US A MESSAGE', dark: true),
              const SizedBox(height: 8),
              Text(
                'How can we help?',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontFamily: 'Georgia'),
              ),
              const SizedBox(height: 18),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Name *'),
                validator: (value) => (value == null || value.trim().length < 2)
                    ? 'Enter your name'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email *'),
                validator: (value) =>
                    value == null ||
                        !RegExp(
                          r'^[^\s@]+@[^\s@]+\.[^\s@]+$',
                        ).hasMatch(value.trim())
                    ? 'Enter a valid email address'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone *',
                  hintText: '10-digit mobile number',
                ),
                validator: (value) =>
                    value == null ||
                        !RegExp(
                          r'^[6-9]\d{9}$',
                        ).hasMatch(value.replaceAll(RegExp(r'\s'), ''))
                    ? 'Enter a valid 10-digit Indian number'
                    : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _occasion,
                decoration: const InputDecoration(labelText: 'Occasion'),
                items: const [
                  DropdownMenuItem(
                    value: '',
                    child: Text('Choose an occasion'),
                  ),
                  DropdownMenuItem(value: 'Birthday', child: Text('Birthday')),
                  DropdownMenuItem(value: 'Wedding', child: Text('Wedding')),
                  DropdownMenuItem(
                    value: 'Anniversary',
                    child: Text('Anniversary'),
                  ),
                  DropdownMenuItem(value: 'Other', child: Text('Other')),
                ],
                onChanged: (value) => setState(() => _occasion = value ?? ''),
              ),
              const SizedBox(height: 12),
              TextFormField(
                minLines: 4,
                maxLines: 6,
                decoration: const InputDecoration(labelText: 'Message *'),
                validator: (value) =>
                    (value == null || value.trim().length < 10)
                    ? 'Enter at least 10 characters'
                    : null,
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Details validated. This demo form does not send messages.',
                      ),
                    ),
                  );
                  _formKey.currentState!.reset();
                  setState(() => _occasion = '');
                },
                child: const Text('Send Message  →'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CartPage extends StatelessWidget {
  const _CartPage({required this.store});

  final BakeryStore store;

  @override
  Widget build(BuildContext context) {
    final cart = store.cart;
    final subtotal = cart.fold<int>(0, (total, line) => total + line.total);
    final delivery = subtotal == 0 ? 0 : 50;

    return Column(
      children: [
        const _PageHero(
          eyebrow: 'YOUR SWEET SELECTION',
          title: 'Your Cart',
          subtitle: 'Freshly baked happiness is just a step away.',
        ),
        _PageWidth(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 44),
            child: cart.isEmpty
                ? _EmptyCart()
                : LayoutBuilder(
                    builder: (context, constraints) {
                      final items = Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Your Items  (${store.cartCount})',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(fontFamily: 'Georgia'),
                          ),
                          const SizedBox(height: 12),
                          ...cart.map(
                            (line) => _CartLineTile(line: line, store: store),
                          ),
                        ],
                      );
                      final summary = _OrderSummary(
                        subtotal: subtotal,
                        delivery: delivery,
                      );

                      if (constraints.maxWidth < 800) {
                        return Column(
                          children: [
                            summary,
                            const SizedBox(height: 24),
                            items,
                          ],
                        );
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 3, child: items),
                          const SizedBox(width: 32),
                          Expanded(child: summary),
                        ],
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}

class _EmptyCart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 35),
      child: Column(
        children: [
          const Icon(Icons.shopping_bag_outlined, size: 46, color: _gold),
          const SizedBox(height: 10),
          Text(
            'Your cart is empty',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontFamily: 'Georgia'),
          ),
          const SizedBox(height: 8),
          const Text('Add a sweet treat to get started.'),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: () => Navigator.pushNamed(context, '/menu'),
            child: const Text('Explore Our Menu  →'),
          ),
        ],
      ),
    );
  }
}

class _CartLineTile extends StatelessWidget {
  const _CartLineTile({required this.line, required this.store});

  final CartLine line;
  final BakeryStore store;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: SizedBox(
              width: 76,
              height: 76,
              child: _NetworkImage(line.product.image),
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  line.product.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '₹${line.product.price} each',
                  style: const TextStyle(color: _muted, fontSize: 12),
                ),
                Row(
                  children: [
                    IconButton(
                      tooltip: 'Decrease quantity',
                      onPressed: () =>
                          _run(context, store.changeQuantity(line.product, -1)),
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text('${line.quantity}'),
                    IconButton(
                      tooltip: 'Increase quantity',
                      onPressed: () =>
                          _run(context, store.changeQuantity(line.product, 1)),
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                    TextButton(
                      onPressed: () =>
                          _run(context, store.removeFromCart(line.product)),
                      child: const Text('Remove'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '₹${line.total}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _OrderSummary extends StatelessWidget {
  const _OrderSummary({required this.subtotal, required this.delivery});

  final int subtotal;
  final int delivery;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Order Summary',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontFamily: 'Georgia'),
            ),
            const SizedBox(height: 12),
            _summaryRow('Subtotal', '₹$subtotal'),
            _summaryRow('Delivery', '₹$delivery'),
            const Divider(),
            _summaryRow('Total', '₹${subtotal + delivery}', bold: true),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => _checkout(context, subtotal, delivery),
              child: const Text('Proceed to Checkout  →'),
            ),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/menu'),
              child: const Text('← Continue Shopping'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontWeight: bold ? FontWeight.bold : null),
          ),
          Text(
            value,
            style: TextStyle(fontWeight: bold ? FontWeight.bold : null),
          ),
        ],
      ),
    );
  }

  void _checkout(BuildContext context, int subtotal, int delivery) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Demo checkout'),
        content: Text(
          'Subtotal: ₹$subtotal\n'
          'Delivery: ₹$delivery\n'
          'Total: ₹${subtotal + delivery}\n\n'
          'This demo does not process payments or submit real orders.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _PageHero extends StatelessWidget {
  const _PageHero({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
  });

  final String eyebrow;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=1600&q=85',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const ColoredBox(color: _chocolate),
          ),
          const ColoredBox(color: Color(0xBB211510)),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _Eyebrow(eyebrow),
              const SizedBox(height: 9),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: 'Georgia',
                  fontSize: 44,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFFEEE2D5)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Eyebrow extends StatelessWidget {
  const _Eyebrow(this.text, {this.dark = false});

  final String text;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: dark ? const Color(0xFFA76D3C) : _gold,
        fontSize: 10,
        letterSpacing: 2,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class _PageWidth extends StatelessWidget {
  const _PageWidth({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: child,
        ),
      ),
    );
  }
}

class _SiteFooter extends StatelessWidget {
  const _SiteFooter();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: _chocolate,
      padding: const EdgeInsets.symmetric(vertical: 42, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth < 650 ? 1 : 4;
              return Wrap(
                spacing: 28,
                runSpacing: 24,
                children: [
                  SizedBox(
                    width: _footerWidth(constraints.maxWidth, columns),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Brand(),
                        SizedBox(height: 12),
                        Text(
                          'Little moments become sweeter with freshly baked happiness.',
                          style: TextStyle(
                            color: Color(0xFFD2C3B7),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: _footerWidth(constraints.maxWidth, columns),
                    child: _FooterLinks(
                      heading: 'Explore',
                      links: const [
                        ('Home', '/'),
                        ('Our Story', '/about'),
                        ('Our Menu', '/menu'),
                        ('Gallery', '/gallery'),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: _footerWidth(constraints.maxWidth, columns),
                    child: const _FooterInfo(
                      heading: 'Get in Touch',
                      lines: [
                        'Coimbatore, Tamil Nadu',
                        '+91 98765 43210',
                        'hello@sweetbite.com',
                      ],
                    ),
                  ),
                  SizedBox(
                    width: _footerWidth(constraints.maxWidth, columns),
                    child: const _FooterInfo(
                      heading: 'Opening Hours',
                      lines: ['Mon–Sat: 9 AM–9 PM', 'Sunday: 10 AM–6 PM'],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  double _footerWidth(double width, int columns) {
    if (columns == 1) return width;
    return (width - (columns - 1) * 28) / columns;
  }
}

class _FooterLinks extends StatelessWidget {
  const _FooterLinks({required this.heading, required this.links});

  final String heading;
  final List<(String, String)> links;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _footerHeading(heading),
        ...links.map(
          (link) => TextButton(
            onPressed: () => Navigator.pushNamed(context, link.$2),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFD2C3B7),
              padding: EdgeInsets.zero,
              alignment: Alignment.centerLeft,
            ),
            child: Text(link.$1),
          ),
        ),
      ],
    );
  }
}

class _FooterInfo extends StatelessWidget {
  const _FooterInfo({required this.heading, required this.lines});

  final String heading;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _footerHeading(heading),
        ...lines.map(
          (line) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Text(
              line,
              style: const TextStyle(color: Color(0xFFD2C3B7), fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }
}

Widget _footerHeading(String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
        color: _gold,
        fontFamily: 'Georgia',
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    ),
  );
}
