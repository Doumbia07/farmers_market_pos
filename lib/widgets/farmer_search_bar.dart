import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/farmer_provider.dart';

class FarmerSearchBar extends ConsumerStatefulWidget {
  const FarmerSearchBar({super.key});

  @override
  ConsumerState<FarmerSearchBar> createState() => _FarmerSearchBarState();
}

class _FarmerSearchBarState extends ConsumerState<FarmerSearchBar> {
  final _controller = TextEditingController();
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final farmerAsync = ref.watch(searchFarmerProvider(_query));
    return Column(
      children: [
        TextField(
          controller: _controller,
          decoration: const InputDecoration(
            labelText: 'Rechercher agriculteur (identifiant ou téléphone)',
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(),
          ),
          onChanged: (value) => setState(() => _query = value),
        ),
        const SizedBox(height: 8),
        farmerAsync.when(
          loading: () => const LinearProgressIndicator(),
          error: (err, _) =>
              Text('Erreur: $err', style: const TextStyle(color: Colors.red)),
          data: (farmer) {
            if (farmer == null) return const Text('Aucun résultat');
            return Card(
              child: ListTile(
                title: Text('${farmer.firstname} ${farmer.lastname}'),
                subtitle: Text(
                  'ID: ${farmer.identifier} | Tél: ${farmer.phone} | Dette: ${farmer.totalOutstanding} FCFA',
                ),
                trailing: const Icon(Icons.arrow_forward),
                onTap: () {
                  context.push('/farmer/${farmer.id}');
                },
              ),
            );
          },
        ),
      ],
    );
  }
}
