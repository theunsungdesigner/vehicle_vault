import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/vehicle.dart';
import '../utils/priority_algorithm.dart';

class VehicleDetailScreen extends StatelessWidget {
  const VehicleDetailScreen({super.key, required this.vehicle});

  final Vehicle vehicle;

  // NumberFormat is not const-constructible, so these live as static finals.
  static final NumberFormat _currencyFormatter =
      NumberFormat.currency(symbol: '\$', decimalDigits: 0);
  static final NumberFormat _mileageFormatter = NumberFormat.decimalPattern();
  static final DateFormat _dateFormatter = DateFormat('MMM d, yyyy');

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(vehicle.displayTitle),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _PriorityBanner(vehicle: vehicle),
            const SizedBox(height: 20),
            _DetailSection(
              title: 'Listing Details',
              rows: [
                _DetailRow(
                  label: 'Price',
                  value: _currencyFormatter.format(vehicle.price),
                ),
                _DetailRow(label: 'Color', value: vehicle.color),
                _DetailRow(
                  label: 'Mileage',
                  value: '${_mileageFormatter.format(vehicle.mileage)} mi',
                ),
                _DetailRow(
                  label: 'Demo Unit',
                  value: vehicle.isDemo ? 'Yes' : 'No',
                ),
              ],
            ),
            const SizedBox(height: 16),
            _DetailSection(
              title: 'Lot Information',
              rows: [
                _DetailRow(
                  label: 'Arrived',
                  value: _dateFormatter.format(vehicle.arrivedAt),
                ),
                _DetailRow(
                  label: 'Days on Lot',
                  value: '${vehicle.daysOnLot} days',
                ),
                _DetailRow(label: 'VIN', value: vehicle.vin),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PriorityBanner extends StatelessWidget {
  const _PriorityBanner({required this.vehicle});

  final Vehicle vehicle;

  static const Map<UrgencyLevel, String> _labels = {
    UrgencyLevel.normal: 'Standard Priority',
    UrgencyLevel.warning: 'Elevated Priority',
    UrgencyLevel.critical: 'Urgent — Sell Now',
  };

  static const Map<UrgencyLevel, Color> _colors = {
    UrgencyLevel.normal: Color(0xFF2E7D32),
    UrgencyLevel.warning: Color(0xFFE65100),
    UrgencyLevel.critical: Color(0xFFC62828),
  };

  static const Map<UrgencyLevel, IconData> _icons = {
    UrgencyLevel.normal: Icons.check_circle_outline,
    UrgencyLevel.warning: Icons.warning_amber_outlined,
    UrgencyLevel.critical: Icons.error_outline,
  };

  @override
  Widget build(BuildContext context) {
    final UrgencyLevel urgency = VehiclePriorityAlgorithm.urgencyLevel(vehicle);
    final double score = VehiclePriorityAlgorithm.score(vehicle);
    final Color color = _colors[urgency]!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        border: Border.all(color: color.withAlpha(100)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(_icons[urgency], color: color),
              const SizedBox(width: 8),
              Text(
                _labels[urgency]!,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const Spacer(),
              Text(
                'Score: ${score.toStringAsFixed(0)}',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            _buildBreakdown(score),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: color.withAlpha(210),
                ),
          ),
        ],
      ),
    );
  }

  // Pulls demoPenaltyDays from the algorithm class so this stays in sync
  // if the penalty value ever changes.
  String _buildBreakdown(double score) {
    final StringBuffer buffer = StringBuffer('${vehicle.daysOnLot} days on lot');
    if (vehicle.isDemo) {
      buffer.write(
        ' + ${VehiclePriorityAlgorithm.demoPenaltyDays}-day demo penalty',
      );
    }
    buffer.write(' = ${score.toStringAsFixed(0)} effective days');
    return buffer.toString();
  }
}

class _DetailSection extends StatelessWidget {
  const _DetailSection({required this.title, required this.rows});

  final String title;
  final List<_DetailRow> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context)
              .textTheme
              .labelLarge
              ?.copyWith(color: Theme.of(context).colorScheme.primary),
        ),
        const SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: Column(
            children: [
              for (int i = 0; i < rows.length; i++) ...[
                rows[i],
                if (i < rows.length - 1)
                  const Divider(height: 1, indent: 16, endIndent: 16),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Text(
            label,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: Colors.grey.shade600),
          ),
          const Spacer(),
          Text(
            value,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
