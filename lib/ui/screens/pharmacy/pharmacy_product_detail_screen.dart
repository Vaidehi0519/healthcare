import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/services/healthcare_activity_service.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_cart_screen.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_screen.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class PharmacyProductDetailScreen extends StatefulWidget {
  const PharmacyProductDetailScreen({super.key, required this.product});

  final PharmacyProduct product;

  @override
  State<PharmacyProductDetailScreen> createState() =>
      _PharmacyProductDetailScreenState();
}

class _PharmacyProductDetailScreenState
    extends State<PharmacyProductDetailScreen> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final unitPrice = PharmacyPrice.parse(product.price);
    final total = PharmacyPrice.format(unitPrice * _quantity);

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
              const PharmacyHeader(title: 'Details'),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(30, 34, 30, 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        height: 222,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF4FC),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: PharmacyProductHero(
                          product: product,
                          width: 210,
                          height: 170,
                        ),
                      ),
                      const SizedBox(height: 31),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.name,
                                  style: AppTextStyles.pharmacyDetailTitle,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  product.amount,
                                  style: AppTextStyles.pharmacyDetailMeta,
                                ),
                              ],
                            ),
                          ),
                          Text(total, style: AppTextStyles.pharmacyDetailPrice),
                        ],
                      ),
                      const SizedBox(height: 28),
                      Row(
                        children: [
                          const Text(
                            'Quantity',
                            style: AppTextStyles.pharmacyDetailSection,
                          ),
                          const Spacer(),
                          _QuantityButton(
                            icon: Icons.remove,
                            onTap: _quantity == 1
                                ? null
                                : () => setState(() => _quantity--),
                          ),
                          SizedBox(
                            width: 46,
                            child: Text(
                              '$_quantity',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.pharmacyQuantity,
                            ),
                          ),
                          _QuantityButton(
                            icon: Icons.add,
                            onTap: () => setState(() => _quantity++),
                          ),
                        ],
                      ),
                      const SizedBox(height: 34),
                      const Text(
                        'Description',
                        style: AppTextStyles.pharmacyDetailSection,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        _descriptionFor(product),
                        style: AppTextStyles.detailBody,
                      ),
                      const SizedBox(height: 34),
                      const Text(
                        'Package details',
                        style: AppTextStyles.pharmacyDetailSection,
                      ),
                      const SizedBox(height: 15),
                      _InfoRow(label: 'Contents', value: product.amount),
                      const SizedBox(height: 12),
                      _InfoRow(label: 'Availability', value: 'In stock'),
                      const SizedBox(height: 12),
                      _InfoRow(label: 'Delivery', value: 'Today, 6 PM - 9 PM'),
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
                  label: 'Add to Cart',
                  onPressed: () async {
                    await HealthcareActivityService.addCartItem(
                      product.toCartItem(quantity: _quantity),
                    );
                    if (!context.mounted) {
                      return;
                    }
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) => PharmacyCartScreen(
                          product: product,
                          quantity: _quantity,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _descriptionFor(PharmacyProduct product) {
    return '${product.name} is available for quick pharmacy delivery. Review the '
        'package information and follow the dosage guidance from your doctor or '
        'pharmacist before use.';
  }
}

class _QuantityButton extends StatelessWidget {
  const _QuantityButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(7),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: enabled ? const Color(0xFF3F82F6) : const Color(0xFFE9EFFF),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Icon(
          icon,
          color: enabled ? Colors.white : const Color(0xFF9BB9F7),
          size: 22,
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label, style: AppTextStyles.pharmacyDetailMeta),
        const Spacer(),
        Text(value, style: AppTextStyles.pharmacyInfoValue),
      ],
    );
  }
}
