import 'package:flutter/material.dart';

/// Demande confirmation avant une suppression (exercice 3).
/// Retourne true seulement si l'utilisateur clique sur Supprimer.
Future<bool> confirmDelete(BuildContext context, String name) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text("Supprimer l'utilisateur"),
      content: Text('Supprimer $name ? Cette action est définitive.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: const Text('Supprimer'),
        ),
      ],
    ),
  );
  return confirmed ?? false; // null : fenêtre fermée sans choisir
}
