import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:markiva/core/storage/local_store.dart';
import 'package:markiva/data/heritage_library_data.dart';
import 'package:markiva/main.dart';
import 'package:markiva/state/auth_controller.dart';
import 'package:markiva/state/markiva_controller.dart';
import 'package:markiva/ui/home/book_reader_screen.dart';
import 'package:markiva/ui/widgets/heritage_artwork.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'auth_controller_test.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Auth gate shows sign in and create profile tabs',
      (WidgetTester tester) async {
    final storage = MemoryAuthStorage();
    final auth = AuthController(storage: storage);
    await auth.initialize();

    await tester.pumpWidget(MarkivaApp(authController: auth));
    await tester.pump();

    expect(find.text('Markiva'), findsOneWidget);
    expect(find.text('Create profile'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Sign in'), findsWidgets);
  });

  testWidgets('Signed in user sees their own library', (WidgetTester tester) async {
    final storage = MemoryAuthStorage();
    final auth = AuthController(storage: storage);
    await auth.initialize();
    final profile = await auth.signUp(
      email: 'reader@gmail.com',
      displayName: 'Mira Reader',
      password: 'Password123',
    );
    expect(profile.displayName, equals('Mira Reader'));

    await tester.pumpWidget(MarkivaApp(authController: auth));
    await tester.pump();
    await tester.pump();

    expect(find.text('Welcome back, Mira'), findsOneWidget);
    expect(find.text('Library'), findsOneWidget);
    expect(find.text('Bookmarks'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('World Heritage Atlas chapter renders illustrated plates',
      (WidgetTester tester) async {
    final atlas =
        heritageLibraryBooks.firstWhere((b) => b.id == 'world-heritage-atlas');
    await tester.pumpWidget(
      ChangeNotifierProvider<MarkivaController>(
        create: (_) => MarkivaController(store: LocalStore(userId: 'art-reader')),
        child: MaterialApp(
          home: BookReaderScreen(book: atlas, initialPage: 1),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.byType(BookReaderScreen), findsOneWidget);
    expect(
      find.byType(HeritageArtwork, skipOffstage: false),
      findsAtLeastNWidgets(5),
    );
    tester.widget<Scrollable>(find.byType(Scrollable).first).controller!.jumpTo(420);
    await tester.pump();
    expect(
      find.text('A Landmark in World History', skipOffstage: false),
      findsOneWidget,
    );
    expect(
      find.byType(HeritageArtwork, skipOffstage: false),
      findsAtLeastNWidgets(5),
    );
    expect(
      find.text(
        atlas.pages.first.sections.first.picture!.caption,
        skipOffstage: false,
      ),
      findsWidgets,
    );
  });
}
