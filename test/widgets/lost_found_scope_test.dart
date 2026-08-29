import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vaarisarthi_final/repositories/local_lost_found_repository.dart';
import 'package:vaarisarthi_final/widgets/lost_found_scope.dart';

void main() {
  testWidgets('LostFoundScope provides repository to descendant widgets', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final repository = LocalLostFoundRepository();

    await tester.pumpWidget(
      LostFoundScope(
        repository: repository,
        child: Builder(
          builder: (context) {
            final repo = LostFoundScope.of(context);
            return Text('Repository type: ${repo.runtimeType}', textDirection: TextDirection.ltr);
          },
        ),
      ),
    );

    expect(find.text('Repository type: LocalLostFoundRepository'), findsOneWidget);
  });
}
