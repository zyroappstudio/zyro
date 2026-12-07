import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/content.dart';

class Enquiry {
  const Enquiry({
    required this.name,
    required this.email,
    required this.phone,
    required this.service,
    required this.message,
  });

  final String name;
  final String email;
  final String phone;
  final String service;
  final String message;

  String get subject => 'New project enquiry — $service';

  String get body => [
    'Name: $name',
    'Email: $email',
    if (phone.isNotEmpty) 'Phone: $phone',
    'Service: $service',
    '',
    message,
  ].join('\n');
}

enum ContactOutcome {
  /// The visitor's email app opened with the enquiry ready to send.
  emailOpened,

  /// No destination configured (CONTACT_EMAIL), so nothing could be sent.
  notConfigured,

  /// The email app could not be opened.
  failed,
}

abstract class ContactService {
  Future<ContactOutcome> send(Enquiry enquiry);
}

/// Delivers enquiries through the visitor's email client (`mailto:`).
///
/// The studio has no backend yet, so this is the only real delivery channel
/// that needs no server. When [email] is empty nothing is sent and the
/// enquiry text is copied to the clipboard so the visitor does not lose it.
class MailtoContactService implements ContactService {
  const MailtoContactService({this.email = StudioContent.contactEmail});

  final String email;

  @override
  Future<ContactOutcome> send(Enquiry enquiry) async {
    if (email.isEmpty) {
      await Clipboard.setData(ClipboardData(text: enquiry.body));
      return ContactOutcome.notConfigured;
    }
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      query:
          'subject=${Uri.encodeComponent(enquiry.subject)}'
          '&body=${Uri.encodeComponent(enquiry.body)}',
    );
    try {
      final ok = await launchUrl(uri);
      return ok ? ContactOutcome.emailOpened : ContactOutcome.failed;
    } catch (_) {
      return ContactOutcome.failed;
    }
  }
}

abstract final class ContactValidators {
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]{2,}$');
  static final _phoneChars = RegExp(r'^[0-9+\-()\s]+$');

  static String? name(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return 'Please enter your name';
    if (s.length < 2) return 'Name is too short';
    return null;
  }

  static String? email(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return 'Please enter your email';
    if (!_email.hasMatch(s)) return 'Enter a valid email address';
    return null;
  }

  /// Optional: empty is fine, otherwise 7–15 digits.
  static String? phone(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return null;
    final digits = s.replaceAll(RegExp(r'\D'), '');
    if (!_phoneChars.hasMatch(s) || digits.length < 7 || digits.length > 15) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  static String? service(String? v) =>
      (v == null || v.isEmpty) ? 'Please choose a service' : null;

  static String? message(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return 'Please describe your project';
    if (s.length < 20) return 'Add a little more detail (20+ characters)';
    return null;
  }
}
