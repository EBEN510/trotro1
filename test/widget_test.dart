import 'package:flutter_test/flutter_test.dart';
import 'package:trotro_track/main.dart';

void main() {

  testWidgets('TroTroTrack app loads successfully',
      (WidgetTester tester) async {

    // Build the app
    await tester.pumpWidget(
      const TroTroTrack(),
    );


    // Check that the app starts
    expect(find.byType(TroTroTrack), findsOneWidget);

  });

}