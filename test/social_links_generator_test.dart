import 'package:flutter_test/flutter_test.dart';
import 'package:social_links_generator/src/whatsapp.dart';

void main() {
  group('generateWhatsAppLink', () {
    test('generates correct WhatsApp link with encoded message', () {
      final link = generateWhatsAppLink(
        phone: '966501234567',
        body: 'Hello World!',
      );

      expect(link, 'https://wa.me/966501234567?text=Hello%20World!');
    });

    test('encodes special characters correctly', () {
      final link = generateWhatsAppLink(
        phone: '966501234567',
        body: 'Hello & welcome 😊',
      );

      expect(
        link,
        'https://wa.me/966501234567?text=Hello%20%26%20welcome%20%F0%9F%98%8A',
      );
    });

    test('works with empty message', () {
      final link = generateWhatsAppLink(phone: '966501234567', body: '');

      expect(link, 'https://wa.me/966501234567?text=');
    });
  });
}
