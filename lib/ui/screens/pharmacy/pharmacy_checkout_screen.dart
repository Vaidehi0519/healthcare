import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/services/healthcare_activity_service.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_payment_screen.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_screen.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class PharmacyCheckoutScreen extends StatelessWidget {
  const PharmacyCheckoutScreen({
    super.key,
    required this.product,
    this.quantity = 1,
    this.cartItems = const <HealthcareCartItem>[],
  });

  final PharmacyProduct product;
  final int quantity;
  final List<HealthcareCartItem> cartItems;

  @override
  Widget build(BuildContext context) {
    final items = cartItems.isEmpty
        ? <HealthcareCartItem>[product.toCartItem(quantity: quantity)]
        : cartItems;
    final subtotal = items.fold<double>(
      0,
      (sum, item) => sum + PharmacyPrice.parse(item.price) * item.quantity,
    );
    final totalQuantity = items.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );
    const deliveryFee = 1.50;
    final total = subtotal + deliveryFee;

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
              const PharmacyHeader(title: 'Checkout'),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(30, 34, 30, 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ...items.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: _CheckoutProductCard(
                            item: item,
                            subtotal:
                                PharmacyPrice.parse(item.price) * item.quantity,
                          ),
                        ),
                      ),
                      const SizedBox(height: 34),
                      const Text(
                        'Delivery address',
                        style: AppTextStyles.pharmacyDetailSection,
                      ),
                      const SizedBox(height: 16),
                      const _CheckoutOption(
                        icon: Icons.location_on_outlined,
                        title: 'Home',
                        subtitle: '4517 Washington Ave. Manchester, Kentucky',
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        'Payment method',
                        style: AppTextStyles.pharmacyDetailSection,
                      ),
                      const SizedBox(height: 16),
                      const _CheckoutOption(
                        icon: Icons.credit_card,
                        title: 'Visa card',
                        subtitle: '**** **** **** 2894',
                      ),
                      const SizedBox(height: 34),
                      _OrderSummary(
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
                        label: 'Pay Now',
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) => PharmacyPaymentScreen(
                                product: product,
                                quantity: totalQuantity,
                                total: total,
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

class _CheckoutProductCard extends StatelessWidget {
  const _CheckoutProductCard({required this.item, required this.subtotal});

  final HealthcareCartItem item;
  final double subtotal;

  @override
  Widget build(BuildContext context) {
    final product = PharmacyProduct.fromCartItem(item);

    return Container(
      height: 112,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: const Color(0xFFE0EAFF), width: 1.2),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: const Color(0xFFEFF4FC),
              borderRadius: BorderRadius.circular(8),
            ),
            child: PharmacyProductHero(product: product, width: 70, height: 64),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(product.name, style: AppTextStyles.pharmacyProductName),
                const SizedBox(height: 7),
                Text(
                  '${product.amount}  |  Qty ${item.quantity}',
                  style: AppTextStyles.pharmacyDetailMeta,
                ),
                const SizedBox(height: 13),
                Text(
                  PharmacyPrice.format(subtotal),
                  style: AppTextStyles.pharmacyProductPrice,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckoutOption extends StatelessWidget {
  const _CheckoutOption({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 74,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: const Color(0xFFE0EAFF), width: 1.2),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              color: Color(0xFFE9EFFF),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFF3F82F6), size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, style: AppTextStyles.pharmacyProductName),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.pharmacyDetailMeta,
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Color(0xFF777777), size: 30),
        ],
      ),
    );
  }
}

class _OrderSummary extends StatelessWidget {
  const _OrderSummary({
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
          _SummaryRow(label: 'Subtotal', value: PharmacyPrice.format(subtotal)),
          const SizedBox(height: 14),
          _SummaryRow(
            label: 'Delivery fee',
            value: PharmacyPrice.format(deliveryFee),
          ),
          const Divider(height: 30, color: Color(0xFFE0EAFF)),
          _SummaryRow(
            label: 'Total',
            value: PharmacyPrice.format(total),
            emphasized: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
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
