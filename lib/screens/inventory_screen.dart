import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/vehicle.dart';
import '../providers/vehicle_provider.dart';
import '../widgets/vehicle_card.dart';
import 'vehicle_detail_screen.dart';

class InventoryScreen extends StatelessWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'VehicleVault',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(64),
          child: _SearchBar(),
        ),
      ),
      body: const _InventoryList(),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search by make, model, or year…',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Theme.of(context).colorScheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
        ),
        // context.read rather than watch — we're calling a method, not observing state.
        onChanged: context.read<VehicleProvider>().updateSearch,
      ),
    );
  }
}

class _InventoryList extends StatelessWidget {
  const _InventoryList();

  @override
  Widget build(BuildContext context) {
    final List<Vehicle> vehicles =
        context.watch<VehicleProvider>().sortedInventory;

    if (vehicles.isEmpty) {
      return const Center(
        child: Text('No vehicles match your search.'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: vehicles.length,
      itemBuilder: (BuildContext context, int index) {
        final Vehicle vehicle = vehicles[index];
        return VehicleCard(
          key: ValueKey(vehicle.id),
          vehicle: vehicle,
          onTap: () => _navigateToDetail(context, vehicle),
        );
      },
    );
  }

  void _navigateToDetail(BuildContext context, Vehicle vehicle) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => VehicleDetailScreen(vehicle: vehicle),
      ),
    );
  }
}
