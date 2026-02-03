String generateWhatsAppLink({required String phone, required String body}) {
  final encodedMessage = Uri.encodeComponent(body);
  return 'https://wa.me/$phone?text=$encodedMessage';
}
