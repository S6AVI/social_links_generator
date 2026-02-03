import 'package:social_links_generator/social_links_generator.dart';

void main() {
  final whatsappLink = generateWhatsAppLink(
    phone: '966501234567',
    body: 'Hello! I am interested in your service.',
  );

  print('WhatsApp Link:');
  print(whatsappLink);
}
