const kDefaultCountryCode = '20';

String? normalizeWhatsAppNumber(String raw) {
  var digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
  if (digits.startsWith('00')) {
    digits = digits.substring(2);
  } else if (digits.startsWith('0')) {
    digits = '$kDefaultCountryCode${digits.substring(1)}';
  } else if (digits.length == 10 && digits.startsWith('1')) {
    digits = '$kDefaultCountryCode$digits';
  }
  return digits.length >= 8 && digits.length <= 15 ? digits : null;
}
