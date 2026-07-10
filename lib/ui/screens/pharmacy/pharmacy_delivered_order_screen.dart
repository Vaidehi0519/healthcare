import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_screen.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class PharmacyDeliveredOrderScreen extends StatelessWidget {
  const PharmacyDeliveredOrderScreen({
    super.key,
    required this.product,
    required this.quantity,
    required this.total,
  });

  final PharmacyProduct product;
  final int quantity;
  final double total;

  @override
  Widget build(BuildContext context) {
    final subtotal = PharmacyPrice.parse(product.price) * quantity;
    const deliveryFee = 1.50;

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
              const PharmacyHeader(title: 'Order Details'),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(30, 34, 30, 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF4FC),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(18),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: Color(0xFF3F82F6),
                              size: 36,
                            ),
                            SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Delivered',
                                    style: AppTextStyles.pharmacyDetailSection,
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    '11:10 AM, Today',
                                    style: AppTextStyles.pharmacyDetailMeta,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        'Medicine',
                        style: AppTextStyles.pharmacyDetailSection,
                      ),
                      const SizedBox(height: 16),
                      _DeliveredProductCard(
                        product: product,
                        quantity: quantity,
                        subtotal: subtotal,
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        'Delivery details',
                        style: AppTextStyles.pharmacyDetailSection,
                      ),
                      const SizedBox(height: 16),
                      const _DeliveredInfoCard(),
                      const SizedBox(height: 30),
                      const Text(
                        'Payment summary',
                        style: AppTextStyles.pharmacyDetailSection,
                      ),
                      const SizedBox(height: 16),
                      _DeliveredSummary(
                        subtotal: subtotal,
                        deliveryFee: deliveryFee,
                        total: total,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  30,
                  12,
                  30,
                  MediaQuery.of(context).padding.bottom + 18,
                ),
                child: PharmacyPrimaryButton(
                  label: 'Back to Pharmacy',
                  onPressed: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                    Navigator.of(context).pushNamed('/pharmacy');
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DeliveredProductCard extends StatelessWidget {
  const _DeliveredProductCard({
    required this.product,
    required this.quantity,
    required this.subtotal,
  });

  final PharmacyProduct product;
  final int quantity;
  final double subtotal;

  @override
  Widget build(BuildContext context) {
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
                  '${product.amount}  |  Qty $quantity',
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

class _DeliveredInfoCard extends StatelessWidget {
  const _DeliveredInfoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF7FAFF),
        borderRadius: BorderRadius.circular(9),
      ),
      padding: const EdgeInsets.all(18),
      child: const Column(
        children: [
          _InfoLine(label: 'Order ID', value: '#HC-2481'),
          SizedBox(height: 14),
          _InfoLine(label: 'Receiver', value: 'Ruchita'),
          SizedBox(height: 14),
          _InfoLine(label: 'Address', value: 'Home, Manchester'),
          SizedBox(height: 14),
          _InfoLine(label: 'Payment', value: 'Visa card'),
        ],
      ),
    );
  }
}

class _DeliveredSummary extends StatelessWidget {
  const _DeliveredSummary({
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
          _InfoLine(label: 'Subtotal', value: PharmacyPrice.format(subtotal)),
          const SizedBox(height: 14),
          _InfoLine(
            label: 'Delivery fee',
            value: PharmacyPrice.format(deliveryFee),
          ),
          const Divider(height: 30, color: Color(0xFFE0EAFF)),
          _InfoLine(
            label: 'Total paid',
            value: PharmacyPrice.format(total),
            emphasized: true,
          ),
        ],
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({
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
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: emphasized
                ? AppTextStyles.pharmacyProductPrice
                : AppTextStyles.pharmacyInfoValue,
          ),
        ),
      ],
    );
  }
}
