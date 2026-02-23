import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/vehicle.dart';
import '../utils/priority_algorithm.dart';

// The left accent bar color maps to urgency: green → normal, amber → warning, red → critical.
class VehicleCard extends StatelessWidget {
  const VehicleCard({
    super.key,
    required this.vehicle,
    required this.onTap,
  });

  final Vehicle vehicle;
  final VoidCallback onTap;

  static const Map<UrgencyLevel, Color> _urgencyColors = {
    UrgencyLevel.normal: Color(0xFF2E7D32),
    UrgencyLevel.warning: Color(0xFFE65100),
    UrgencyLevel.critical: Color(0xFFC62828),
  };

  static const double _accentBarWidth = 6;

  static final NumberFormat _currencyFormatter =
      NumberFormat.currency(symbol: '\$', decimalDigits: 0);

  @override
  Widget build(BuildContext context) {
    final UrgencyLevel urgency = VehiclePriorityAlgorithm.urgencyLevel(vehicle);
    final Color accentColor = _urgencyColors[urgency]!;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: _accentBarWidth, color: accentColor),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _TitleRow(vehicle: vehicle),
                      const SizedBox(height: 6),
                      _MetaRow(vehicle: vehicle, accentColor: accentColor),
                    ],
                  ),
                ),
              ),
              _PriceColumn(vehicle: vehicle, formatter: _currencyFormatter),
            ],
          ),
        ),
      ),
    );
  }
}

class _TitleRow extends StatelessWidget {
  const _TitleRow({required this.vehicle});

  final Vehicle vehicle;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            vehicle.displayTitle,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w600),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (vehicle.isDemo) _DemoBadge(colorScheme: colorScheme),
      ],
    );
  }
}

class _DemoBadge extends StatelessWidget {
  const _DemoBadge({required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        'DEMO',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: colorScheme.onSecondaryContainer,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.8,
            ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.vehicle, required this.accentColor});

  final Vehicle vehicle;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final Color subtleGrey = Colors.grey.shade600;

    return Row(
      children: [
        Icon(Icons.schedule_outlined, size: 14, color: accentColor),
        const SizedBox(width: 4),
        Text(
          '${vehicle.daysOnLot}d on lot',
          style:
              Theme.of(context).textTheme.bodySmall?.copyWith(color: accentColor),
        ),
        const SizedBox(width: 16),
        Icon(Icons.color_lens_outlined, size: 14, color: subtleGrey),
        const SizedBox(width: 4),
        Text(
          vehicle.color,
          style:
              Theme.of(context).textTheme.bodySmall?.copyWith(color: subtleGrey),
        ),
      ],
    );
  }
}

class _PriceColumn extends StatelessWidget {
  const _PriceColumn({required this.vehicle, required this.formatter});

  final Vehicle vehicle;
  final NumberFormat formatter;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            formatter.format(vehicle.price),
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Icon(
            Icons.chevron_right,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
