import 'package:flutter/material.dart';

import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../ui/widgets.dart';

class BillsScreen extends StatefulWidget {
  const BillsScreen({super.key});

  @override
  State<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends State<BillsScreen> {
  int _biller = 0;
  int? _bill = 0;
  int? _from;

  Future<void> _pickBiller() async {
    final i = await showPickerSheet(
      context,
      title: 'Choose biller',
      items: [for (final b in MockData.billers) (b, null)],
    );
    if (i != null && mounted) {
      setState(() {
        _biller = i;
        _bill = MockData.billers[i] == MockData.bills.first.biller ? 0 : null;
      });
    }
  }

  Future<void> _pickConsumer() async {
    final bills = MockData.bills
        .where((b) => b.biller == MockData.billers[_biller])
        .toList();
    if (bills.isEmpty) return;
    final i = await showPickerSheet(
      context,
      title: 'Consumer number',
      items: [for (final b in bills) (b.consumerNo, b.label)],
    );
    if (i != null && mounted) setState(() => _bill = i);
  }

  Future<void> _pickFrom() async {
    final i = await showPickerSheet(
      context,
      title: 'Pay from',
      items: [for (final a in MockData.accounts) (a.title, a.masked)],
    );
    if (i != null && mounted) setState(() => _from = i);
  }

  void _pay() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('Bill payment submitted'),
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    final bill = _bill == null ? null : MockData.bills[_bill!];
    return Scaffold(
      backgroundColor: c.surface,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HeroHeader(
            title: 'Pay bills',
            trailing: PillChip(
              label: 'Biller',
              icon: Icons.add_rounded,
              background: c.accent,
              foreground: c.hero,
              onTap: () {},
            ),
            bottom: bill == null
                ? null
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Amount due',
                        style: TextStyle(color: c.onHeroMuted, fontSize: 13),
                      ),
                      const SizedBox(height: Space.xs),
                      BalanceText(amount: bill.payable, size: 36),
                    ],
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
                        label: "Biller's name",
                        value: MockData.billers[_biller],
                        leading: CircleAvatar(
                          radius: 16,
                          backgroundColor: c.inverseSurface,
                          child: Icon(
                            Icons.bolt_rounded,
                            size: 18,
                            color: c.accent,
                          ),
                        ),
                        onTap: _pickBiller,
                      ),
                      const SizedBox(height: Space.lg),
                      FieldTile(
                        label: 'Consumer number',
                        value: bill == null
                            ? null
                            : '${bill.consumerNo} · ${bill.label}',
                        placeholder: 'No saved consumer numbers',
                        onTap: _pickConsumer,
                      ),
                      if (bill != null) ...[
                        const SizedBox(height: Space.xl),
                        const SectionHeader(title: 'Bill details'),
                        const SizedBox(height: Space.md),
                        InfoPanel(
                          rows: [
                            ('Consumer name', Text(bill.consumerName)),
                            ('Due date', Text(bill.dueDate)),
                            (
                              'Payable by due date',
                              Text(formatPkr(bill.payable)),
                            ),
                            (
                              'Payable after due date',
                              Text(formatPkr(bill.payableAfterDue)),
                            ),
                            ('Status', _StatusChip(paid: bill.paid)),
                          ],
                        ),
                        const SizedBox(height: Space.xl),
                        Text(
                          'Pay from',
                          style: TextStyle(
                            fontSize: 13,
                            color: c.textMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: Space.sm),
                        if (_from == null)
                          FieldTile(
                            label: '',
                            value: null,
                            placeholder: 'Select an account',
                            onTap: _pickFrom,
                          )
                        else
                          AccountCard(
                            account: MockData.accounts[_from!],
                            onTap: _pickFrom,
                          ),
                        const SizedBox(height: Space.sm),
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              foregroundColor: c.primary,
                              padding: EdgeInsets.zero,
                            ),
                            child: const Text('View limits'),
                          ),
                        ),
                        const SizedBox(height: Space.lg),
                        PrimaryButton(
                          label: 'Pay ${formatPkr(bill.payable)}',
                          icon: Icons.check_rounded,
                          onPressed: _from == null || bill.paid ? null : _pay,
                        ),
                      ],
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

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.paid});
  final bool paid;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return PillChip(
      label: paid ? 'Paid' : 'Unpaid',
      icon: paid ? Icons.check_circle_rounded : Icons.schedule_rounded,
      background: paid ? c.primary : c.accent,
      foreground: paid ? c.onHero : c.hero,
    );
  }
}
