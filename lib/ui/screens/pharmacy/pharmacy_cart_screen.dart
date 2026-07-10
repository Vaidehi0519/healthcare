import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/services/healthcare_activity_service.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_checkout_screen.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_screen.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class PharmacyCartScreen extends StatefulWidget {
  const PharmacyCartScreen({super.key, this.product, this.quantity = 1});

  final PharmacyProduct? product;
  final int quantity;

  @override
  State<PharmacyCartScreen> createState() => _PharmacyCartScreenState();
}

class _PharmacyCartScreenState extends State<PharmacyCartScreen> {
  bool _loading = true;
  List<HealthcareCartItem> _items = <HealthcareCartItem>[];

  @override
  void initState() {
    super.initState();
    _loadCart();
  }

  Future<void> _loadCart() async {
    final items = await HealthcareActivityService.getCartItems();
    if (!mounted) {
      return;
    }

    setState(() {
      _items = items;
      _loading = false;
    });
  }

  Future<void> _setQuantity(HealthcareCartItem item, int quantity) async {
    await HealthcareActivityService.updateCartQuantity(item.id, quantity);
    await _loadCart();
  }

  Future<void> _removeItem(HealthcareCartItem item) async {
    await HealthcareActivityService.removeCartItem(item.id);
    await _loadCart();
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('${item.name} removed from cart')));
  }

  @override
  Widget build(BuildContext context) {
    final subtotal = _items.fold<double>(
      0,
      (sum, item) => sum + PharmacyPrice.parse(item.price) * item.quantity,
    );
    const deliveryFee = 1.50;
    final total = _items.isEmpty ? 0.0 : subtotal + deliveryFee;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.white,
        systemNavigationBarColor: Colors.white,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 43),
              const PharmacyHeader(title: 'My Cart'),
              Expanded(
                child: _loading
                    ? const Center(child: CircularProgressIndicator())
                    : _items.isEmpty
                    ? const _EmptyCartState()
                    : SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(30, 34, 30, 30),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ..._items.map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: _CartItemCard(
                                  item: item,
                                  onDecrease: item.quantity == 1
                                      ? null
                                      : () => _setQuantity(
                                          item,
                                          item.quantity - 1,
                                        ),
                                  onIncrease: () =>
                                      _setQuantity(item, item.quantity + 1),
                                  onRemove: () => _removeItem(item),
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            const _PrescriptionReminder(),
                            const SizedBox(height: 30),
                            const Text(
                              'Order summary',
                              style: AppTextStyles.pharmacyDetailSection,
                            ),
                            const SizedBox(height: 16),
                            _CartSummary(
                              subtotal: subtotal,
                              deliveryFee: deliveryFee,
                              total: total,
                            ),
                          ],
                        ),
                      ),
              ),
              Container(
                padding: EdgeInsets.fromLTRB(
                  30,
                  16,
                  30,
                  MediaQuery.of(context).padding.bottom + 18,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 16,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Total',
                            style: AppTextStyles.pharmacyDetailMeta,
                          ),
                          const SizedBox(height: 7),
                          Text(
                            PharmacyPrice.format(total),
                            style: AppTextStyles.pharmacyDetailPrice,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 156,
                      child: PharmacyPrimaryButton(
                        label: 'Checkout',
                        onPressed: _items.isEmpty
                            ? null
                            : () {
                                final item = _items.first;
                                final product = PharmacyProduct.fromCartItem(
                                  item,
                                );
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (context) =>
                                        PharmacyCheckoutScreen(
                                          product: product,
                                          quantity: item.quantity,
                                          cartItems: _items,
                                        ),
                                  ),
                                );
                              },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  const _CartItemCard({
    required this.item,
    required this.onDecrease,
    required this.onIncrease,
    required this.onRemove,
  });

  final HealthcareCartItem item;
  final VoidCallback? onDecrease;
  final VoidCallback onIncrease;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final product = PharmacyProduct.fromCartItem(item);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: const Color(0xFFE0EAFF), width: 1.2),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            width: 94,
            height: 94,
            decoration: BoxDecoration(
              color: const Color(0xFFEFF4FC),
              borderRadius: BorderRadius.circular(8),
            ),
            child: PharmacyProductHero(product: product, width: 74, height: 68),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        product.name,
                        style: AppTextStyles.pharmacyProductName,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Remove',
                      onPressed: onRemove,
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Color(0xFF777777),
                        size: 22,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                Text(product.amount, style: AppTextStyles.pharmacyDetailMeta),
                const SizedBox(height: 13),
                Text(product.price, style: AppTextStyles.pharmacyProductPrice),
                const SizedBox(height: 13),
                Row(
                  children: [
                    _MiniQuantityButton(icon: Icons.remove, onTap: onDecrease),
                    SizedBox(
                      width: 38,
                      child: Text(
                        '${item.quantity}',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.pharmacyQuantity,
                      ),
                    ),
                    _MiniQuantityButton(icon: Icons.add, onTap: onIncrease),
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

class _EmptyCartState extends StatelessWidget {
  const _EmptyCartState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: Color(0xFFEFF4FC),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.shopping_cart_outlined,
                color: Color(0xFF3F82F6),
                size: 34,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Your cart is empty',
              style: AppTextStyles.pharmacyDetailSection,
            ),
            const SizedBox(height: 8),
            const Text(
              'Add medicines from the pharmacy to review them here.',
              textAlign: TextAlign.center,
              style: AppTextStyles.pharmacyDetailMeta,
            ),
            const SizedBox(height: 22),
            PharmacyPrimaryButton(
              label: 'Browse Pharmacy',
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniQuantityButton extends StatelessWidget {
  const _MiniQuantityButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(5),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: enabled ? const Color(0xFF3F82F6) : const Color(0xFFE9EFFF),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Icon(
          icon,
          color: enabled ? Colors.white : const Color(0xFF9BB9F7),
          size: 18,
        ),
      ),
    );
  }
}

class _PrescriptionReminder extends StatelessWidget {
  const _PrescriptionReminder();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEFF4FC),
        borderRadius: BorderRadius.circular(9),
      ),
      padding: const EdgeInsets.all(16),
      child: const Row(
        children: [
          Icon(Icons.description_outlined, color: Color(0xFF3F82F6), size: 28),
          SizedBox(width: 14),
          Expanded(
            child: Text(
              'Upload prescription if required before delivery.',
              style: AppTextStyles.pharmacyInfoValue,
            ),
          ),
        ],
      ),
    );
  }
}

class _CartSummary extends StatelessWidget {
  const _CartSummary({
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
  });

  final double subtotal;
  final double deliveryFee;
  final double total;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF7FAFF),
        borderRadius: BorderRadius.circular(9),
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          _SummaryLine(
            label: 'Subtotal',
            value: PharmacyPrice.format(subtotal),
          ),
          const SizedBox(height: 14),
          _SummaryLine(
            label: 'Delivery fee',
            value: PharmacyPrice.format(deliveryFee),
          ),
          const Divider(height: 30, color: Color(0xFFE0EAFF)),
          _SummaryLine(
            label: 'Total',
            value: PharmacyPrice.format(total),
            emphasized: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: emphasized
              ? AppTextStyles.pharmacyProductName
              : AppTextStyles.pharmacyDetailMeta,
        ),
        const Spacer(),
        Text(
          value,
          style: emphasized
              ? AppTextStyles.pharmacyProductPrice
              : AppTextStyles.pharmacyInfoValue,
        ),
      ],
    );
  }
}
