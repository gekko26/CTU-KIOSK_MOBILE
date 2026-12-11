import 'package:flutter_test/flutter_test.dart';

import 'package:ctu_kiosk_mobile/models/admin_transaction.dart';

void main() {
  group('PaymentMethod.fromRaw', () {
    test('maps known Supabase values', () {
      expect(PaymentMethod.fromRaw('cash'), PaymentMethod.cash);
      expect(PaymentMethod.fromRaw('cashless_manual'), PaymentMethod.qr);
      expect(PaymentMethod.fromRaw(' CASH '), PaymentMethod.cash);
    });

    test('maps anything else to null (shown as "—")', () {
      expect(PaymentMethod.fromRaw(null), isNull);
      expect(PaymentMethod.fromRaw(''), isNull);
      expect(PaymentMethod.fromRaw('card'), isNull);
    });
  });

  test('AdminTransaction exposes the payment method label', () {
    AdminTransaction tx(dynamic method) => AdminTransaction.fromJson({
      'local_transaction_id': 1,
      if (method != null) 'payment_method': method,
    });

    expect(tx('cash').paymentMethodLabel, 'Cash');
    expect(tx('cashless_manual').paymentMethodLabel, 'QR');
    expect(tx(null).paymentMethodLabel, '—');
  });
}
