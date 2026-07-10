import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_order_tracking_screen.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_screen.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class PharmacyPaymentScreen extends StatefulWidget {
  const PharmacyPaymentScreen({
    super.key,
    required this.product,
    required this.quantity,
    required this.total,
  });

  final PharmacyProduct product;
  final int quantity;
  final double total;

  @override
  State<PharmacyPaymentScreen> createState() => _PharmacyPaymentScreenState();
}

class _PharmacyPaymentScreenState extends State<PharmacyPaymentScreen> {
  int _selectedMethod = 0;
  bool _paid = false;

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
          child: _paid
              ? _PaymentSuccess(
                  product: widget.product,
                  quantity: widget.quantity,
                  total: widget.total,
                )
              : _paymentForm(),
        ),
      ),
    );
  }

  Widget _paymentForm() {
    return Column(
      children: [
        const SizedBox(height: 43),
        const PharmacyHeader(title: 'Payment'),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(30, 34, 30, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _PaymentTotalCard(
                  product: widget.product,
                  quantity: widget.quantity,
                  total: widget.total,
                ),
                const SizedBox(height: 34),
                const Text(
                  'Choose payment method',
                  style: AppTextStyles.pharmacyDetailSection,
                ),
                const SizedBox(height: 16),
                _PaymentMethodTile(
                  icon: Icons.credit_card,
                  title: 'Credit / Debit Card',
                  subtitle: 'Visa ending in 2894',
                  selected: _selectedMethod == 0,
                  onTap: () => setState(() => _selectedMethod = 0),
                ),
                const SizedBox(height: 14),
                _PaymentMethodTile(
                  icon: Icons.account_balance_wallet_outlined,
                  title: 'Wallet',
                  subtitle: 'Healthcare wallet balance available',
                  selected: _selectedMethod == 1,
                  onTap: () => setState(() => _selectedMethod = 1),
                ),
                const SizedBox(height: 14),
                _PaymentMethodTile(
                  icon: Icons.payments_outlined,
                  title: 'Cash on Delivery',
                  subtitle: 'Pay when your order arrives',
                  selected: _selectedMethod == 2,
                  onTap: () => setState(() => _selectedMethod = 2),
                ),
                const SizedBox(height: 34),
                const Text(
                  'Card details',
                  style: AppTextStyles.pharmacyDetailSection,
                ),
                const SizedBox(height: 16),
                const _PaymentInput(label: 'Card holder', value: 'Ruchita'),
                const SizedBox(height: 14),
                const _PaymentInput(
                  label: 'Card number',
                  value: '4242 4242 4242 2894',
                ),
                const SizedBox(height: 14),
                const Row(
                  children: [
                    Expanded(
                      child: _PaymentInput(label: 'Expiry', value: '08/28'),
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: _PaymentInput(label: 'CVV', value: '123'),
                    ),
                  ],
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
            label: 'Confirm Payment',
            onPressed: () => setState(() => _paid = true),
          ),
        ),
      ],
    );
  }
}

class _PaymentTotalCard extends StatelessWidget {
  const _PaymentTotalCard({
    required this.product,
    required this.quantity,
    required this.total,
  });

  final PharmacyProduct product;
  final int quantity;
  final double total;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEFF4FC),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(9),
            ),
            child: PharmacyProductHero(product: product, width: 60, height: 56),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name, style: AppTextStyles.pharmacyProductName),
                const SizedBox(height: 8),
                Text(
                  'Qty $quantity  |  Today delivery',
                  style: AppTextStyles.pharmacyDetailMeta,
                ),
              ],
            ),
          ),
          Text(
            PharmacyPrice.format(total),
            style: AppTextStyles.pharmacyDetailPrice,
          ),
        ],
      ),
    );
  }
}

class _PaymentMethodTile extends StatelessWidget {
  const _PaymentMethodTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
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
          height: 74,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: selected
                  ? const Color(0xFF3F82F6)
                  : const Color(0xFFE0EAFF),
              width: 1.2,
            ),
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
              Icon(
                selected ? Icons.radio_button_checked : Icons.radio_button_off,
                color: selected
                    ? const Color(0xFF3F82F6)
                    : const Color(0xFFA6A6A6),
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaymentInput extends StatelessWidget {
  const _PaymentInput({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: const Color(0xFFE0EAFF), width: 1.2),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: AppTextStyles.pharmacyFormLabel),
          const SizedBox(height: 6),
          Text(value, style: AppTextStyles.pharmacyInfoValue),
        ],
      ),
    );
  }
}

class _PaymentSuccess extends StatelessWidget {
  const _PaymentSuccess({
    required this.product,
    required this.quantity,
    required this.total,
  });

  final PharmacyProduct product;
  final int quantity;
  final double total;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        30,
        80,
        30,
        MediaQuery.of(context).padding.bottom + 18,
      ),
      child: Column(
        children: [
          const PharmacyHeader(title: 'Payment'),
          const Spacer(),
          Container(
            width: 108,
            height: 108,
            decoration: const BoxDecoration(
              color: Color(0xFFE9EFFF),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_rounded,
              color: Color(0xFF3F82F6),
              size: 64,
            ),
          ),
          const SizedBox(height: 28),
          const Text(
            'Payment Successful',
            style: AppTextStyles.pharmacyDetailTitle,
          ),
          const SizedBox(height: 12),
          Text(
            '${PharmacyPrice.format(total)} paid successfully. Your pharmacy '
            'order is being prepared.',
            textAlign: TextAlign.center,
            style: AppTextStyles.detailBody,
          ),
          const Spacer(),
          PharmacyPrimaryButton(
            label: 'Track Order',
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (context) => PharmacyOrderTrackingScreen(
                    product: product,
                    quantity: quantity,
                    total: total,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
