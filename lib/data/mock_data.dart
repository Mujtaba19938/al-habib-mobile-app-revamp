import 'package:flutter/material.dart';

/// Mock domain values. All names and account numbers are placeholders.

@immutable
class Account {
  const Account({
    required this.id,
    required this.title,
    required this.masked,
    required this.balance,
    required this.icon,
  });
  final String id;
  final String title;
  final String masked;
  final double balance;
  final IconData icon;
}

@immutable
class Activity {
  const Activity({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.icon,
  });
  final String title;
  final String subtitle;

  /// Negative = money out.
  final double amount;
  final IconData icon;
}

@immutable
class Payee {
  const Payee({required this.name, required this.bank, required this.masked});
  final String name;
  final String bank;
  final String masked;
}

@immutable
class Bill {
  const Bill({
    required this.biller,
    required this.consumerNo,
    required this.label,
    required this.consumerName,
    required this.payable,
    required this.payableAfterDue,
    required this.dueDate,
    required this.paid,
  });
  final String biller;
  final String consumerNo;
  final String label;
  final String consumerName;
  final double payable;
  final double payableAfterDue;
  final String dueDate;
  final bool paid;
}

abstract final class MockData {
  static const userName = 'Sara Ahmed';
  static const firstName = 'Sara';
  static const maskedIban = 'PK00 BAHL •••• •••• 2201';
  static const lastLogin = 'Last login 11 Aug, 12:29 PM';

  static const accounts = [
    Account(
      id: 'cs',
      title: 'Current & Savings',
      masked: '•••2201',
      balance: 92445.71,
      icon: Icons.account_balance_wallet_outlined,
    ),
    Account(
      id: 'td',
      title: 'Term Deposits',
      masked: '•••4410',
      balance: 0,
      icon: Icons.savings_outlined,
    ),
    Account(
      id: 'cc',
      title: 'Credit Card',
      masked: '•••8152',
      balance: 0,
      icon: Icons.credit_card,
    ),
  ];

  static const activity = [
    Activity(
      title: 'K-Electric',
      subtitle: 'Bill paid · Today, 10:12 AM',
      amount: -4152,
      icon: Icons.bolt,
    ),
    Activity(
      title: 'Ali Raza',
      subtitle: 'Transfer · Today, 09:40 AM',
      amount: -15000,
      icon: Icons.north_east,
    ),
    Activity(
      title: 'Salary credit',
      subtitle: 'Received · Yesterday',
      amount: 85000,
      icon: Icons.south_west,
    ),
    Activity(
      title: 'Mobile top-up',
      subtitle: 'Paid · Yesterday, 06:22 PM',
      amount: -500,
      icon: Icons.phone_iphone,
    ),
  ];

  static const payees = [
    Payee(name: 'Ali Raza', bank: 'Bank AL Habib', masked: '•••7731'),
    Payee(name: 'Hina Malik', bank: 'Meezan Bank', masked: '•••0915'),
    Payee(name: 'Usman Tariq', bank: 'HBL', masked: '•••3348'),
  ];

  static const billers = ['K-Electric', 'SSGC', 'PTCL', 'KWSC'];

  static const bills = [
    Bill(
      biller: 'K-Electric',
      consumerNo: '0400000000000',
      label: 'Home',
      consumerName: 'Consumer Name',
      payable: 4152,
      payableAfterDue: 4498,
      dueDate: '21 Aug 2020',
      paid: false,
    ),
  ];
}

/// Formats PKR amounts as `92,445` + `.71` so the decimals can be dimmed.
(String whole, String decimals) splitAmount(double value) {
  final abs = value.abs();
  final fixed = abs.toStringAsFixed(2);
  final dot = fixed.indexOf('.');
  final intPart = fixed.substring(0, dot);
  final buf = StringBuffer();
  for (var i = 0; i < intPart.length; i++) {
    if (i > 0 && (intPart.length - i) % 3 == 0) buf.write(',');
    buf.write(intPart[i]);
  }
  return (buf.toString(), fixed.substring(dot));
}

String formatPkr(double value, {bool signed = false}) {
  final (w, d) = splitAmount(value);
  final sign = signed ? (value < 0 ? '-' : '+') : (value < 0 ? '-' : '');
  return '${sign}PKR $w$d';
}
