import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfollio/main.dart';

void main() {
  Future<void> pumpAtSize(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const KritikPortfolioApp());
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('Desktop layout renders all portfolio sections without overflow',
      (WidgetTester tester) async {
    await pumpAtSize(tester, const Size(1440, 900));

    expect(find.text('Available for Freelance Projects'), findsOneWidget);
    expect(find.text('Flutter.'), findsOneWidget);
    expect(find.text('Explore My Projects'), findsOneWidget);
    expect(find.text('Featured Projects'), findsOneWidget);
    expect(find.text('Audio Cutter'), findsWidgets);
    expect(find.text('Video Cutter'), findsOneWidget);
    expect(find.text('Voice Calculator'), findsOneWidget);
    expect(find.text('Special Reminder'), findsOneWidget);
    expect(find.text('About Me'), findsOneWidget);
    expect(find.text('Qualifications'), findsOneWidget);
    expect(find.text('Graduation in BCA'), findsOneWidget);
    expect(find.text('IGNOU'), findsOneWidget);
    expect(find.text('Score: 59.68%'), findsOneWidget);
    expect(find.text('Score: 64.8%'), findsNWidgets(2));
    expect(find.text('My Skills'), findsOneWidget);
    expect(find.text('Database Design'), findsOneWidget);
    expect(find.text('HTML & CSS'), findsOneWidget);
    expect(find.text("Let's Work Together"), findsOneWidget);
    expect(find.text('+91 8102575318'), findsOneWidget);
    expect(find.text('khodiyarkritik97@gmail.com'), findsOneWidget);
    expect(find.text('Build • Create • Grow'), findsOneWidget);
  });

  testWidgets('Tablet layout renders cleanly without overflow',
      (WidgetTester tester) async {
    await pumpAtSize(tester, const Size(840, 1024));
    expect(find.text('Featured Projects'), findsOneWidget);
    expect(find.text('Download Resume'), findsOneWidget);
  });

  testWidgets('Mobile layout renders cleanly with mobile menu button',
      (WidgetTester tester) async {
    await pumpAtSize(tester, const Size(390, 844));
    expect(find.byIcon(Icons.menu_rounded), findsOneWidget);
    expect(find.text('Available for Freelance Projects'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.menu_rounded));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Projects'), findsWidgets);
  });

  testWidgets('Clicking Audio Cutter opens ProjectDetailsPage',
      (WidgetTester tester) async {
    await pumpAtSize(tester, const Size(1440, 900));

    await tester.ensureVisible(find.text('Audio Cutter').last);
    await tester.tap(find.text('Audio Cutter').last);
    await tester.pumpAndSettle();

    expect(find.text('Back to Portfolio'), findsOneWidget);
    expect(find.text('Key Features'), findsOneWidget);
    expect(find.text('Tech Stack & Architecture'), findsOneWidget);
  });
}
