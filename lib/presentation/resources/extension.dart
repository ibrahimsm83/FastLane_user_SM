// ignore: camel_case_extensions

import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:timeago/timeago.dart' as timeago;

extension extString on String {
  
  bool get isValidEmail {
    final emailRegExp = RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    return emailRegExp.hasMatch(this);
  }

  //Capitalization
  String capitalize() {
    return "${this[0].toUpperCase()}${this.substring(1).toLowerCase()}";
  }

  bool get isValidName {
    final nameRegExp =
        RegExp(r"^\s*([A-Za-z]{1,}([\.,] |[-']| ))+[A-Za-z]+\.?\s*$");
    return nameRegExp.hasMatch(this);
  }

  bool get isValidPassword {
    final passwordRegExp =
        RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$');
    return passwordRegExp.hasMatch(this);
  }

  // bool get isNotNull {
  //   return this != null;
  // }

  bool get isValidPhone {
    final phoneRegExp = RegExp(r"^\+?0[0-9]{10}$");
    return phoneRegExp.hasMatch(this);
  }
}

extension StringCasingExtension on String {
  String toCapitalized() =>
      length > 0 ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}' : '';
}


extension TimeAgoExtension on String {
  /// Converts ISO date string (e.g. "2025-10-29T14:55:27.000000Z")
  /// into a human-readable format like "8 hours ago"
  String get timeAgo {
    if (isEmpty) return '';
    try {
      final dateTime = DateTime.parse(this).toLocal();
      return timeago.format(dateTime);
    } catch (e) {
      return '';
    }
  }
}
extension MaskFormatterExtensions on MaskTextInputFormatter {
  static MaskTextInputFormatter get phoneUS => MaskTextInputFormatter(
    mask: '(###) ###-####',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );
}
// extension DateFormate on String {
//   String toDateFormate() {
//     var selectdateFormate = this.split(' ')[0];
//     var a = Jiffy(selectdateFormate).yMMMMd;
//     return a;
//   }
//}