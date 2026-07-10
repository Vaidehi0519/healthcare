import 'package:flutter_test/flutter_test.dart';
import 'package:healthcare/services/healthcare_activity_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const panadol = HealthcareCartItem(
    id: 'panadol-20pcs',
    name: 'Panadol',
    amount: '20pcs',
    price: r'$15.99',
    artwork: 'box',
    accentColorValue: 0xFF6F8EEA,
  );

  test('cart items persist quantities and sync count', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});

    await HealthcareActivityService.addCartItem(panadol);
    await HealthcareActivityService.addCartItem(panadol.copyWith(quantity: 2));

    var items = await HealthcareActivityService.getCartItems();
    expect(items, hasLength(1));
    expect(items.single.quantity, 3);
    expect(await HealthcareActivityService.getCartCount(), 3);

    await HealthcareActivityService.updateCartQuantity(panadol.id, 5);
    items = await HealthcareActivityService.getCartItems();
    expect(items.single.quantity, 5);
    expect(await HealthcareActivityService.getCartCount(), 5);

    await HealthcareActivityService.removeCartItem(panadol.id);
    expect(await HealthcareActivityService.getCartItems(), isEmpty);
    expect(await HealthcareActivityService.getCartCount(), 0);
  });
}
