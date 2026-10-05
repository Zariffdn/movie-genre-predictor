import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movie_genre_predictor/main.dart';
import 'package:movie_genre_predictor/src/example_plots.dart';
import 'package:movie_genre_predictor/src/genre_model.dart';

void main() {
  late GenreModel model;

  setUpAll(() {
    model = GenreModel.fromJson(
      jsonDecode(File('assets/model.json').readAsStringSync())
          as Map<String, dynamic>,
    );
  });

  testWidgets('shows predicted genres and their top words', (tester) async {
    await tester.pumpWidget(GenreApp(loadModel: () async => model));
    await tester.pumpAndSettle();

    // The first example plot is the western.
    await tester.enterText(find.byType(TextField), examplePlots.first);
    await tester.tap(find.text('Predict genres'));
    await tester.pumpAndSettle();

    expect(find.text('Predicted genres'), findsOneWidget);
    final western = find.ancestor(
      of: find.text('Western'),
      matching: find.byType(Card),
    );
    expect(western, findsOneWidget);
    expect(
      find.descendant(of: western, matching: find.text('cattle')),
      findsOneWidget,
    );
  });

  testWidgets('top words are read out as words, not as checkboxes', (
    tester,
  ) async {
    // A Chip marks itself as selectable. Phones don't announce that, but the
    // web reads each word out as an unticked checkbox, and these words can't
    // be picked.
    await tester.pumpWidget(GenreApp(loadModel: () async => model));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), examplePlots.first);
    await tester.tap(find.text('Predict genres'));
    await tester.pumpAndSettle();

    // Only the node that reads the word: "Other genres" is a ListTile, which
    // has a selected state of its own.
    final word = find.semantics.byLabel(RegExp('gunslinger'));
    expect(word, findsOne);
    expect(
      find.semantics.descendant(
        of: word,
        matching: find.semantics.byAnyFlag([
          SemanticsFlag.hasCheckedState,
          SemanticsFlag.hasSelectedState,
        ]),
        matchRoot: true,
      ),
      findsNothing,
    );
  });

  testWidgets('warns when the text has too few known words', (tester) async {
    await tester.pumpWidget(GenreApp(loadModel: () async => model));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'A cowboy.');
    await tester.tap(find.text('Predict genres'));
    await tester.pumpAndSettle();

    // "A" is too short to be a token, so "cowboy" is the only known word.
    expect(
      find.textContaining('knows only 1 word in this text'),
      findsOneWidget,
    );
  });

  testWidgets('an empty box asks for a plot; extra taps do not queue copies', (
    tester,
  ) async {
    await tester.pumpWidget(GenreApp(loadModel: () async => model));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Predict genres'));
    await tester.pump(); // let the SnackBar appear

    expect(find.text('Type or paste a plot summary first.'), findsOneWidget);
    expect(find.text('Predicted genres'), findsNothing);

    // Once the message has fully slid in, two more quick taps replace it
    // instead of queueing copies, so six seconds later (one 4-second message
    // plus its animations) it's gone. Without the wait, the taps would end it
    // in its first frame, and a fix that still queues copies would pass too.
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Predict genres'));
    await tester.tap(find.text('Predict genres'));
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.text('Type or paste a plot summary first.'), findsNothing);
  });

  testWidgets('text with no known words shows no genres at all', (
    tester,
  ) async {
    // With no known words the raw model would still say "Drama" (its
    // intercept alone clears the threshold), so the app must not show it.
    await tester.pumpWidget(GenreApp(loadModel: () async => model));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextField),
      'Zzyzx qwertyuiop blorfing!',
    );
    await tester.tap(find.text('Predict genres'));
    await tester.pumpAndSettle();

    expect(find.textContaining('None of these words'), findsOneWidget);
    expect(find.text('Drama'), findsNothing);
    expect(find.text('Predicted genres'), findsNothing);
  });

  testWidgets('About page shows test scores and dataset credit', (
    tester,
  ) async {
    await tester.pumpWidget(GenreApp(loadModel: () async => model));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('About the model'));
    await tester.pumpAndSettle();

    expect(find.text('Western'), findsOneWidget); // a row of the scores table
    // The credits are further down; ListView only builds what's on screen.
    await tester.scrollUntilVisible(
      find.textContaining('CMU Movie Summary Corpus'),
      200,
    );
    expect(find.textContaining('CMU Movie Summary Corpus'), findsOneWidget);
  });
}
