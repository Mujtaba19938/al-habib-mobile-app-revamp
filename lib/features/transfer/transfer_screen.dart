import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../ui/widgets.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final _amount = TextEditingController();
  int _target = 0; // 0 = existing payee, 1 = my accounts
  int _when = 0; // 0 = now, 1 = later
  int? _payee;
  int _from = 0;
  DateTime? _date;

  @override
  void initState() {
    super.initState();
    _amount.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  bool get _valid =>
      _payee != null &&
      (double.tryParse(_amount.text) ?? 0) > 0 &&
      (_when == 0 || _date != null);

  Future<void> _pickPayee() async {
    final items = _target == 0
        ? [for (final p in MockData.payees) (p.name, '${p.bank} ${p.masked}')]
        : [for (final a in MockData.accounts.skip(1)) (a.title, a.masked)];
    final i = await showPickerSheet(
      context,
      title: _target == 0 ? 'Choose payee' : 'Choose account',
      items: items,
    );
    if (i != null && mounted) setState(() => _payee = i);
  }

  Future<void> _pickFrom() async {
    final i = await showPickerSheet(
      context,
      title: 'Transfer from',
      items: [for (final a in MockData.accounts) (a.title, a.masked)],
    );
    if (i != null && mounted) setState(() => _from = i);
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
      initialDate: _date ?? now.add(const Duration(days: 1)),
    );
    if (d != null && mounted) setState(() => _date = d);
  }

  void _submit() {
    final messenger = ScaffoldMessenger.of(context);
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(
          _when == 0 ? 'Transfer submitted' : 'Transfer scheduled',
        ),
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    final payeeName = _payee == null
        ? null
        : _target == 0
            ? MockData.payees[_payee!].name
            : MockData.accounts.skip(1).elementAt(_payee!).title;
    return Scaffold(
      backgroundColor: c.surface,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HeroHeader(
            title: 'Transfer money',
            trailing: PillChip(
              label: 'Payee',
              icon: Icons.add_rounded,
              background: c.accent,
              foreground: c.text,
              onTap: () {},
            ),
            bottom: SegmentedPill(
              dark: true,
              options: const ['Existing payee', 'My accounts'],
              selected: _target,
              onChanged: (i) => setState(() {
                _target = i;
                _payee = null;
              }),
            ),
          ),
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -Space.lg),
              child: ContentSheet(
                padding: const EdgeInsets.only(top: Space.md),
                child: Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(
                      Space.xl,
                      0,
                      Space.xl,
                      Space.xxl,
                    ),
                    children: [
                      FieldTile(
                        label: 'To',
                        value: payeeName,
                        placeholder: _target == 0
                            ? 'Select a payee'
                            : 'Select an account',
                        leading: CircleAvatar(
                          radius: 16,
                          backgroundColor: c.hero,
                          child: Icon(
                            Icons.person_rounded,
                            size: 18,
                            color: c.accent,
                          ),
                        ),
                        onTap: _pickPayee,
                      ),
                      const SizedBox(height: Space.xl),
                      Text(
                        'From',
                        style: TextStyle(
                          fontSize: 13,
                          color: c.textMuted,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: Space.sm),
                      AccountCard(
                        account: MockData.accounts[_from],
                        onTap: _pickFrom,
                      ),
                      const SizedBox(height: Space.xxl),
                      _AmountInput(controller: _amount),
                      Center(
                        child: TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            foregroundColor: c.primary,
                          ),
                          child: const Text('View limits'),
                        ),
                      ),
                      const SizedBox(height: Space.md),
                      Text(
                        'Transfer when',
                        style: TextStyle(
                          fontSize: 13,
                          color: c.textMuted,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: Space.sm),
                      SegmentedPill(
                        options: const ['Now', 'Later'],
                        selected: _when,
                        onChanged: (i) => setState(() => _when = i),
                      ),
                      if (_when == 1) ...[
                        const SizedBox(height: Space.md),
                        FieldTile(
                          label: 'Date',
                          value: _date == null
                              ? null
                              : '${_date!.day}/${_date!.month}/${_date!.year}',
                          placeholder: 'Pick a date',
                          trailing: Icon(
                            Icons.calendar_today_outlined,
                            size: 18,
                            color: c.text,
                          ),
                          onTap: _pickDate,
                        ),
                      ],
                      const SizedBox(height: Space.xxl),
                      PrimaryButton(
                        label: 'Transfer',
                        icon: Icons.north_east_rounded,
                        onPressed: _valid ? _submit : null,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AmountInput extends StatelessWidget {
  const _AmountInput({required this.controller});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Column(
      children: [
        Text(
          'Amount',
          style: TextStyle(fontSize: 13, color: c.textMuted),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'PKR',
              style: TextStyle(
                fontSize: 18,
                color: c.textMuted,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: Space.sm),
            IntrinsicWidth(
              child: ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 40),
                child: TextField(
                  controller: controller,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                        RegExp(r'^\d*\.?\d{0,2}')),
                  ],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 44,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -1.5,
                    color: c.text,
                  ),
                  cursorColor: c.primary,
                  decoration: InputDecoration(
                    hintText: '0',
                    hintStyle: TextStyle(color: c.line),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
