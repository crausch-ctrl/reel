import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reel/providers/movie_providers.dart';
import 'package:reel/screens/search_screen.dart';
import 'package:reel/services/movie_service.dart';
import 'package:reel/widgets/error_view.dart';


void main() {
  testWidgets('Search screen shows error state with Retry button',
  (tester) async{
    final client = MockClient((request) async{
      return http.Response('Server error', 500);
    });
    final service = MovieService(client:client, token: 'fake-token');

    await tester.pumpWidget(
      ProviderScope(
        retry: (retryCount, error) => null,
        overrides: [movieServiceProvider.overrideWithValue(service)],
        child: const MaterialApp(home: SearchScreen()),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byType(ErrorView), findsOneWidget);
    expect(find.text('Retry'),findsOneWidget);
  });

}