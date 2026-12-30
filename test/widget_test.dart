import 'package:atelier7_crud/widgets/confirm_dialog.dart';
import 'package:atelier7_crud/widgets/user_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('La suppression demande une confirmation', (tester) async {
    bool? confirmed;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              confirmed = await confirmDelete(context, 'Sara');
            },
            child: const Text('Ouvrir'),
          ),
        ),
      ),
    );
    for (final (button, expected) in [
      ('Annuler', false),
      ('Supprimer', true),
    ]) {
      await tester.tap(find.text('Ouvrir'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(button));
      await tester.pumpAndSettle();
      expect(confirmed, expected);
    }
  });

  test('Les validateurs refusent un nom vide et un email sans @', () {
    expect(validateName('  '), 'Veuillez saisir un nom');
    expect(validateName('Sara'), isNull);
    expect(validateEmail('sara.example.com'), 'Email invalide');
    expect(validateEmail('sara@example.com'), isNull);
  });

  testWidgets('La boîte de dialogue valide puis renvoie la saisie', (
    tester,
  ) async {
    UserInput? result;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              result = await showUserDialog(
                context,
                name: 'Sara',
                email: 'sara@example.com',
              );
            },
            child: const Text('Ouvrir'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Ouvrir'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, '');
    await tester.tap(find.text('Mettre à jour'));
    await tester.pumpAndSettle();
    expect(find.text('Veuillez saisir un nom'), findsOneWidget);
    expect(result, isNull);

    await tester.enterText(find.byType(TextFormField).first, 'Sara Alaoui');
    await tester.tap(find.text('Mettre à jour'));
    await tester.pumpAndSettle();
    expect(result?.name, 'Sara Alaoui');
    expect(result?.email, 'sara@example.com');
  });
}
