import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_delivered_order_screen.dart';
import 'package:healthcare/ui/screens/pharmacy/pharmacy_screen.dart';
import 'package:healthcare/ui/theme/app_text_styles.dart';

class PharmacyOrderTrackingScreen extends StatelessWidget {
  const PharmacyOrderTrackingScreen({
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
              const PharmacyHeader(title: 'Order Tracking'),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(30, 34, 30, 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _TrackingHeroCard(
                        product: product,
                        quantity: quantity,
                        total: total,
                      ),
                      const SizedBox(height: 34),
                      const Text(
                        'Delivery status',
                        style: AppTextStyles.pharmacyDetailSection,
                      ),
                      const SizedBox(height: 20),
                      const _TrackingStep(
                        title: 'Order placed',
                        subtitle: 'Your pharmacy order has been received',
                        time: '9:40 AM',
                        completed: true,
                      ),
                      const _TrackingStep(
                        title: 'Packed',
                        subtitle: 'Medicine packed and prescription checked',
                        time: '10:05 AM',
                        completed: true,
                      ),
                      const _TrackingStep(
                        title: 'On the way',
                        subtitle: 'Delivery partner is heading to your address',
                        time: '10:30 AM',
                        completed: true,
                      ),
                      const _TrackingStep(
                        title: 'Delivered',
                        subtitle: 'Order delivered to Home address',
                        time: '11:10 AM',
                        completed: true,
                        isLast: true,
                      ),
                      const SizedBox(height: 30),
                      const _DeliveryInfoCard(),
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
                  label: 'View Delivered Details',
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) => PharmacyDeliveredOrderScreen(
                          product: product,
                          quantity: quantity,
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
      ),
    );
  }
}

class _TrackingHeroCard extends StatelessWidget {
  const _TrackingHeroCard({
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
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(9),
            ),
            child: PharmacyProductHero(product: product, width: 62, height: 58),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Order #HC-2481',
                  style: AppTextStyles.pharmacyProductName,
                ),
                const SizedBox(height: 8),
                Text(
                  '${product.name}  |  Qty $quantity',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.pharmacyDetailMeta,
                ),
                const SizedBox(height: 9),
                Text(
                  PharmacyPrice.format(total),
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

class _TrackingStep extends StatelessWidget {
  const _TrackingStep({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.completed,
    this.isLast = false,
  });

  final String title;
  final String subtitle;
  final String time;
  final bool completed;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: completed
                      ? const Color(0xFF3F82F6)
                      : const Color(0xFFE9EFFF),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  completed ? Icons.check : Icons.circle_outlined,
                  color: completed ? Colors.white : const Color(0xFF9BB9F7),
                  size: 17,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(width: 2, color: const Color(0xFFE0EAFF)),
                ),
            ],
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: AppTextStyles.pharmacyProductName,
                        ),
                      ),
                      Text(time, style: AppTextStyles.pharmacyDetailMeta),
                    ],
                  ),
                  const SizedBox(height: 7),
                  Text(subtitle, style: AppTextStyles.pharmacyDetailMeta),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DeliveryInfoCard extends StatelessWidget {
  const _DeliveryInfoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF7FAFF),
        borderRadius: BorderRadius.circular(9),
      ),
      padding: const EdgeInsets.all(18),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Delivered to', style: AppTextStyles.pharmacyProductName),
          SizedBox(height: 10),
          Text(
            'Home - 4517 Washington Ave. Manchester, Kentucky',
            style: AppTextStyles.pharmacyDetailMeta,
          ),
          SizedBox(height: 16),
          Text('Received by Ruchita', style: AppTextStyles.pharmacyInfoValue),
        ],
      ),
    );
  }
}
