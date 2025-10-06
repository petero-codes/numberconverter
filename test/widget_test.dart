import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:number_system_converter/main.dart';

void main() {
  testWidgets('Number System Converter smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const NumberSystemConverterApp());

    // Verify that the app title is displayed
    expect(find.text('Number System Converter'), findsOneWidget);
    
    // Verify that the input section is displayed
    expect(find.text('Number System Converter'), findsOneWidget);
    expect(find.text('Select Input System:'), findsOneWidget);
    expect(find.text('Enter Number:'), findsOneWidget);
    
    // Verify that the convert button is present
    expect(find.text('Convert'), findsOneWidget);
    
    // Verify that the reset button is present
    expect(find.text('Reset'), findsOneWidget);
    
    // Verify that the output section is displayed
    expect(find.text('Converted Values'), findsOneWidget);
  });
}
