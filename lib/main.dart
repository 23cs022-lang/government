import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'src/app.dart';
import 'src/services/auth_service.dart';
import 'src/services/local_bookmarks_service.dart';
import 'src/services/local_application_tracker.dart';

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();

    debugPrint('⚠️ Running in demo mode with local authentication');

    // Initialize all local services with error handling
    AuthService? authService;
    BookmarksService? bookmarksService;
    ApplicationTrackerService? trackerService;

    try {
      authService = AuthService();
      await authService.init();
      debugPrint('✅ AuthService initialized successfully');
    } catch (e, stackTrace) {
      debugPrint('❌ AuthService initialization failed: $e');
      debugPrintStack(stackTrace: stackTrace);
      authService = AuthService();
    }

    try {
      bookmarksService = BookmarksService();
      await bookmarksService.init();
      debugPrint('✅ BookmarksService initialized successfully');
    } catch (e, stackTrace) {
      debugPrint('❌ BookmarksService initialization failed: $e');
      debugPrintStack(stackTrace: stackTrace);
      bookmarksService = BookmarksService();
    }

    try {
      trackerService = ApplicationTrackerService();
      await trackerService.init();
      debugPrint('✅ ApplicationTrackerService initialized successfully');
    } catch (e, stackTrace) {
      debugPrint('❌ ApplicationTrackerService initialization failed: $e');
      debugPrintStack(stackTrace: stackTrace);
      trackerService = ApplicationTrackerService();
    }

    runApp(
      ProviderScope(
        overrides: [
          authServiceProvider.overrideWithValue(authService ?? AuthService()),
          currentUserProvider.overrideWith((ref) => (authService ?? AuthService()).currentUser),
          bookmarksServiceProvider.overrideWithValue(bookmarksService ?? BookmarksService()),
          bookmarkedIdsProvider.overrideWith((ref) => (bookmarksService ?? BookmarksService()).bookmarkedIds),
          applicationTrackerProvider.overrideWithValue(trackerService ?? ApplicationTrackerService()),
        ],
        child: const GovConnectApp(),
      ),
    );
  } catch (e, stackTrace) {
    debugPrint('❌ Fatal error during app initialization: $e');
    debugPrintStack(stackTrace: stackTrace);
    
    // Show error UI as fallback
    runApp(
      MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            title: const Text('Startup Error'),
            backgroundColor: Colors.red,
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error, color: Colors.red, size: 64),
                const SizedBox(height: 16),
                const Text(
                  'Failed to start application',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Error: $e',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => exit(0),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text('Exit'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Set up error handler for uncaught exceptions
  FlutterError.onError = (FlutterErrorDetails details) {
    debugPrint('❌ Flutter Error: ${details.exception}');
    debugPrintStack(stackTrace: details.stack);
  };
}
