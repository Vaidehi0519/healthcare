import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/services/healthcare_activity_service.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_cart_screen.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_product_detail_screen.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class PharmacyScreen extends StatelessWidget {
  const PharmacyScreen({super.key});

  static const List<PharmacyProduct> _popularProducts = [
    PharmacyProduct(
      name: 'Panadol',
      amount: '20pcs',
      price: r'$15.99',
      artwork: ProductArtwork.box,
      accentColor: Color(0xFF6F8EEA),
    ),
    PharmacyProduct(
      name: 'Bodrex Herbal',
      amount: '100ml',
      price: r'$7.99',
      artwork: ProductArtwork.bottle,
      accentColor: Color(0xFF2F7DE1),
    ),
    PharmacyProduct(
      name: 'Konidin',
      amount: '3pcs',
      price: r'$5.99',
      artwork: ProductArtwork.blister,
      accentColor: Color(0xFF48A0E5),
    ),
  ];

  static const List<PharmacyProduct> _saleProducts = [
    PharmacyProduct(
      name: 'OBH Combi',
      amount: '75ml',
      price: r'$9.99',
      oldPrice: r'$10.99',
      artwork: ProductArtwork.sachet,
      accentColor: Color(0xFFE04B4B),
    ),
    PharmacyProduct(
      name: 'Betadine',
      amount: '50ml',
      price: r'$6.99',
      oldPrice: r'$8.99',
      artwork: ProductArtwork.bottle,
      accentColor: Color(0xFF2F7DE1),
    ),
    PharmacyProduct(
      name: 'Bodrexin',
      amount: '75ml',
      price: r'$7.99',
      oldPrice: r'$9.99',
      artwork: ProductArtwork.blister,
      accentColor: Color(0xFF48A0E5),
    ),
  ];

  static List<PharmacyProduct> get allProducts => <PharmacyProduct>[
    ..._popularProducts,
    ..._saleProducts,
  ];

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.white,
        systemNavigationBarColor: Colors.white,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: SizedBox(height: 43)),
              const SliverToBoxAdapter(child: _PharmacyHeader()),
              const SliverToBoxAdapter(child: SizedBox(height: 42)),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                sliver: SliverToBoxAdapter(
                  child: _PharmacySearchField(products: allProducts),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 50)),
              const SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                sliver: SliverToBoxAdapter(child: _PrescriptionBanner()),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 45)),
              SliverToBoxAdapter(
                child: _ProductSection(
                  title: 'Popular Product',
                  products: _popularProducts,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 48)),
              SliverToBoxAdapter(
                child: _ProductSection(
                  title: 'Product on Sale',
                  products: _saleProducts,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 30)),
            ],
          ),
        ),
      ),
    );
  }
}

class _PharmacyHeader extends StatelessWidget {
  const _PharmacyHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: SizedBox(
        height: 40,
        child: Row(
          children: [
            IconButton(
              tooltip: 'Back',
              onPressed: () => Navigator.of(context).maybePop(),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 40, height: 40),
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: Color(0xFF18191E),
                size: 26,
              ),
            ),
            const Expanded(
              child: Center(
                child: Text('Pharmacy', style: AppTextStyles.screenTitle),
              ),
            ),
            const SizedBox(width: 40),
          ],
        ),
      ),
    );
  }
}

class _PharmacySearchField extends StatelessWidget {
  const _PharmacySearchField({required this.products});

  final List<PharmacyProduct> products;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () {
          showSearch<void>(
            context: context,
            delegate: _PharmacySearchDelegate(products),
          );
        },
        child: Container(
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFBDD2FF), width: 1.2),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: const Row(
            children: [
              Icon(Icons.search, color: Color(0xFFA6A6A6), size: 25),
              SizedBox(width: 17),
              Expanded(
                child: Text(
                  'Search drugs, category...',
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.pharmacySearchHint,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PharmacySearchDelegate extends SearchDelegate<void> {
  _PharmacySearchDelegate(this.products);

  final List<PharmacyProduct> products;

  @override
  String get searchFieldLabel => 'Search drugs, category...';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          tooltip: 'Clear',
          onPressed: () => query = '',
          icon: const Icon(Icons.close),
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      tooltip: 'Back',
      onPressed: () => close(context, null),
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) => _buildProductResults(context);

  @override
  Widget buildSuggestions(BuildContext context) =>
      _buildProductResults(context);

  Widget _buildProductResults(BuildContext context) {
    final normalizedQuery = query.trim().toLowerCase();
    final results = normalizedQuery.isEmpty
        ? products
        : products
              .where(
                (product) =>
                    product.name.toLowerCase().contains(normalizedQuery) ||
                    product.amount.toLowerCase().contains(normalizedQuery),
              )
              .toList();

    if (results.isEmpty) {
      return const Center(
        child: Text(
          'No medicines found',
          style: AppTextStyles.pharmacyDetailMeta,
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: results.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final product = results[index];
        return _ProductListTile(
          product: product,
          onTap: () {
            close(context, null);
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) =>
                    PharmacyProductDetailScreen(product: product),
              ),
            );
          },
        );
      },
    );
  }
}

class _PrescriptionBanner extends StatelessWidget {
  const _PrescriptionBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 136,
      decoration: BoxDecoration(
        color: const Color(0xFFEFF4FC),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.fromLTRB(25, 20, 18, 18),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Order quickly with\nPrescription',
                  style: AppTextStyles.pharmacyBannerTitle,
                ),
                const Spacer(),
                SizedBox(
                  height: 30,
                  child: FilledButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Prescription upload added for pharmacist review.',
                          ),
                        ),
                      );
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF3F82F6),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(7),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    child: const Text(
                      'Upload Prescription',
                      style: AppTextStyles.pharmacyBannerButton,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 9),
          const SizedBox(
            width: 93,
            height: 88,
            child: CustomPaint(painter: _TabletStripPainter()),
          ),
        ],
      ),
    );
  }
}

class _ProductSection extends StatelessWidget {
  const _ProductSection({required this.title, required this.products});

  final String title;
  final List<PharmacyProduct> products;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Row(
            children: [
              Expanded(
                child: Text(title, style: AppTextStyles.pharmacySectionTitle),
              ),
              TextButton(
                onPressed: () => _showProductsSheet(context),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 28),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('See all', style: AppTextStyles.homeSeeAll),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        SizedBox(
          height: 164,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 30),
            itemCount: products.length,
            separatorBuilder: (context, index) => const SizedBox(width: 21),
            itemBuilder: (context, index) {
              return _ProductCard(product: products[index]);
            },
          ),
        ),
      ],
    );
  }

  void _showProductsSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
            shrinkWrap: true,
            itemCount: products.length + 1,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              if (index == 0) {
                return Text(title, style: AppTextStyles.pharmacySectionTitle);
              }

              final product = products[index - 1];
              return _ProductListTile(
                product: product,
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) =>
                          PharmacyProductDetailScreen(product: product),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}

class _ProductListTile extends StatelessWidget {
  const _ProductListTile({required this.product, required this.onTap});

  final PharmacyProduct product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        borderRadius: BorderRadius.circular(9),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: const Color(0xFFE0EAFF), width: 1.2),
          ),
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF4FC),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: PharmacyProductHero(
                  product: product,
                  width: 44,
                  height: 40,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: AppTextStyles.pharmacyProductName,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      product.amount,
                      style: AppTextStyles.pharmacyDetailMeta,
                    ),
                  ],
                ),
              ),
              Text(product.price, style: AppTextStyles.pharmacyProductPrice),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product});

  final PharmacyProduct product;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        borderRadius: BorderRadius.circular(9),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (context) =>
                  PharmacyProductDetailScreen(product: product),
            ),
          );
        },
        child: Container(
          width: 118,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: const Color(0xFFE0EAFF), width: 1.2),
          ),
          padding: const EdgeInsets.fromLTRB(8, 14, 8, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Center(
                  child: SizedBox(
                    width: 82,
                    height: 72,
                    child: CustomPaint(painter: ProductPainter(product)),
                  ),
                ),
              ),
              Text(
                product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.pharmacyProductName,
              ),
              const SizedBox(height: 2),
              Text(
                product.amount,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.pharmacyProductAmount,
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    child: Text(
                      product.price,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.pharmacyProductPrice,
                    ),
                  ),
                  if (product.oldPrice != null) ...[
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        product.oldPrice!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.pharmacyProductOldPrice,
                      ),
                    ),
                  ],
                  const Spacer(),
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: FilledButton(
                      onPressed: () async {
                        await HealthcareActivityService.addCartItem(
                          product.toCartItem(),
                        );
                        if (!context.mounted) {
                          return;
                        }
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) =>
                                PharmacyCartScreen(product: product),
                          ),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${product.name} added to cart'),
                          ),
                        );
                      },
                      style: FilledButton.styleFrom(
                        padding: EdgeInsets.zero,
                        backgroundColor: const Color(0xFF3F82F6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 19,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PharmacyProductHero extends StatelessWidget {
  const PharmacyProductHero({
    super.key,
    required this.product,
    this.width = 180,
    this.height = 160,
  });

  final PharmacyProduct product;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(painter: ProductPainter(product)),
    );
  }
}

class PharmacyHeader extends StatelessWidget {
  const PharmacyHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: SizedBox(
        height: 40,
        child: Row(
          children: [
            IconButton(
              tooltip: 'Back',
              onPressed: () => Navigator.of(context).maybePop(),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 40, height: 40),
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: Color(0xFF18191E),
                size: 26,
              ),
            ),
            Expanded(
              child: Center(
                child: Text(title, style: AppTextStyles.screenTitle),
              ),
            ),
            const SizedBox(width: 40),
          ],
        ),
      ),
    );
  }
}

class PharmacyPrimaryButton extends StatelessWidget {
  const PharmacyPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF3F82F6),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
        ),
        child: Text(label, style: AppTextStyles.primaryButton),
      ),
    );
  }
}

class PharmacyPrice {
  const PharmacyPrice._();

  static double parse(String price) {
    return double.tryParse(price.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
  }

  static String format(double amount) {
    return '\$${amount.toStringAsFixed(2)}';
  }
}

class ProductPainter extends CustomPainter {
  const ProductPainter(this.product);

  final PharmacyProduct product;

  @override
  void paint(Canvas canvas, Size size) {
    switch (product.artwork) {
      case ProductArtwork.box:
        _paintBox(canvas, size);
      case ProductArtwork.bottle:
        _paintBottle(canvas, size);
      case ProductArtwork.blister:
        _paintBlister(canvas, size);
      case ProductArtwork.sachet:
        _paintSachet(canvas, size);
    }
  }

  void _paintBox(Canvas canvas, Size size) {
    final shadow = Paint()..color = Colors.black.withValues(alpha: 0.08);
    canvas.drawOval(
      Rect.fromLTWH(
        size.width * 0.20,
        size.height * 0.74,
        size.width * 0.58,
        7,
      ),
      shadow,
    );

    final front = Path()
      ..moveTo(size.width * 0.18, size.height * 0.35)
      ..lineTo(size.width * 0.72, size.height * 0.27)
      ..lineTo(size.width * 0.82, size.height * 0.63)
      ..lineTo(size.width * 0.30, size.height * 0.72)
      ..close();
    canvas.drawPath(front, Paint()..color = const Color(0xFFF2F5FF));
    canvas.drawPath(
      front,
      Paint()
        ..color = const Color(0xFFD8E3FF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    final side = Path()
      ..moveTo(size.width * 0.72, size.height * 0.27)
      ..lineTo(size.width * 0.88, size.height * 0.38)
      ..lineTo(size.width * 0.82, size.height * 0.63)
      ..close();
    canvas.drawPath(side, Paint()..color = const Color(0xFFE6ECFF));

    final label = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.31,
        size.height * 0.40,
        size.width * 0.34,
        size.height * 0.16,
      ),
      const Radius.circular(3),
    );
    canvas.drawRRect(label, Paint()..color = product.accentColor);
    canvas.drawLine(
      Offset(size.width * 0.25, size.height * 0.33),
      Offset(size.width * 0.66, size.height * 0.28),
      Paint()
        ..color = const Color(0xFFD5B0E7)
        ..strokeWidth = 5,
    );
  }

  void _paintBottle(Canvas canvas, Size size) {
    final centerX = size.width * 0.50;
    canvas.drawOval(
      Rect.fromLTWH(
        size.width * 0.26,
        size.height * 0.78,
        size.width * 0.48,
        7,
      ),
      Paint()..color = Colors.black.withValues(alpha: 0.08),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(centerX - 16, size.height * 0.25, 32, size.height * 0.55),
        const Radius.circular(7),
      ),
      Paint()..color = Colors.white,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(centerX - 16, size.height * 0.25, 32, size.height * 0.55),
        const Radius.circular(7),
      ),
      Paint()
        ..color = const Color(0xFFE5EAF2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(centerX - 13, size.height * 0.47, 26, 15),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFFF7FAFF),
    );
    canvas.drawRect(
      Rect.fromLTWH(centerX - 11, size.height * 0.51, 22, 4),
      Paint()..color = product.accentColor,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(centerX - 12, size.height * 0.15, 24, 10),
        const Radius.circular(3),
      ),
      Paint()..color = product.accentColor,
    );
    canvas.drawRect(
      Rect.fromLTWH(centerX - 8, size.height * 0.23, 16, 4),
      Paint()..color = const Color(0xFFE9EDF3),
    );
  }

  void _paintBlister(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(size.width * 0.10, size.height * 0.44);
    canvas.rotate(-0.08);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.18,
          0,
          size.width * 0.52,
          size.height * 0.24,
        ),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFFE9EEF4),
    );
    for (var i = 0; i < 4; i++) {
      canvas.drawCircle(
        Offset(size.width * (0.27 + i * 0.12), size.height * 0.12),
        5,
        Paint()..color = Colors.white,
      );
    }
    canvas.restore();
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.38, size.height * 0.23, 35, 25),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFFF8FCFF),
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.42, size.height * 0.30, 28, 5),
      Paint()..color = product.accentColor,
    );
    canvas.drawCircle(
      Offset(size.width * 0.72, size.height * 0.34),
      8,
      Paint()..color = const Color(0xFFFFD875),
    );
  }

  void _paintSachet(Canvas canvas, Size size) {
    canvas.drawOval(
      Rect.fromLTWH(
        size.width * 0.25,
        size.height * 0.78,
        size.width * 0.44,
        7,
      ),
      Paint()..color = Colors.black.withValues(alpha: 0.08),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.35, size.height * 0.22, 30, 44),
        const Radius.circular(2),
      ),
      Paint()..color = const Color(0xFFF4F8FF),
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.35, size.height * 0.22, 30, 12),
      Paint()..color = product.accentColor,
    );
    for (var i = 0; i < 4; i++) {
      canvas.drawCircle(
        Offset(size.width * (0.32 + i * 0.10), size.height * 0.77),
        5,
        Paint()..color = const Color(0xFFE5D75A),
      );
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.40, size.height * 0.46, 20, 12),
        const Radius.circular(2),
      ),
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant ProductPainter oldDelegate) {
    return oldDelegate.product != product;
  }
}

class _TabletStripPainter extends CustomPainter {
  const _TabletStripPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(size.width * 0.12, size.height * 0.28);
    canvas.rotate(-0.38);

    final strip = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width * 0.78, size.height * 0.54),
      const Radius.circular(6),
    );
    canvas.drawRRect(strip, Paint()..color = const Color(0xFFC9D2D8));
    canvas.drawRRect(
      strip,
      Paint()
        ..color = const Color(0xFFAAB5BC)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8,
    );

    for (var row = 0; row < 2; row++) {
      for (var col = 0; col < 5; col++) {
        final center = Offset(
          size.width * (0.10 + col * 0.145),
          size.height * (0.14 + row * 0.24),
        );
        canvas.drawOval(
          Rect.fromCenter(
            center: center + const Offset(1.5, 2.5),
            width: size.width * 0.12,
            height: size.height * 0.08,
          ),
          Paint()..color = Colors.black.withValues(alpha: 0.16),
        );
        canvas.drawCircle(
          center,
          size.width * 0.055,
          Paint()..color = const Color(0xFFF4EFE4),
        );
        canvas.drawCircle(
          center.translate(-1.5, -1.8),
          size.width * 0.032,
          Paint()..color = Colors.white.withValues(alpha: 0.72),
        );
      }
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class PharmacyProduct {
  const PharmacyProduct({
    required this.name,
    required this.amount,
    required this.price,
    required this.artwork,
    required this.accentColor,
    this.oldPrice,
  });

  final String name;
  final String amount;
  final String price;
  final String? oldPrice;
  final ProductArtwork artwork;
  final Color accentColor;

  String get id => '${name.toLowerCase()}-${amount.toLowerCase()}';

  HealthcareCartItem toCartItem({int quantity = 1}) {
    return HealthcareCartItem(
      id: id,
      name: name,
      amount: amount,
      price: price,
      oldPrice: oldPrice,
      artwork: artwork.name,
      accentColorValue: accentColor.toARGB32(),
      quantity: quantity,
    );
  }

  factory PharmacyProduct.fromCartItem(HealthcareCartItem item) {
    return PharmacyProduct(
      name: item.name,
      amount: item.amount,
      price: item.price,
      oldPrice: item.oldPrice,
      artwork: ProductArtwork.values.firstWhere(
        (artwork) => artwork.name == item.artwork,
        orElse: () => ProductArtwork.box,
      ),
      accentColor: Color(item.accentColorValue),
    );
  }
}

enum ProductArtwork { box, bottle, blister, sachet }
