import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lumina_books/features/auth/presentation/login_screen.dart';
import 'package:lumina_books/features/auth/presentation/register_screen.dart';
import 'package:lumina_books/features/books/presentation/book_detail_screen.dart';
import 'package:lumina_books/features/reader/presentation/pdf_reader_screen.dart';
import 'package:lumina_books/features/upload/presentation/upload_book_screen.dart';
import 'package:lumina_books/features/profile/presentation/profile_screen.dart';
import 'package:lumina_books/features/auth/presentation/auth_provider.dart';
import 'package:lumina_books/shared/widgets/main_shell_layout.dart';

// GoRouter Provider to handle reactivity on authentication changes
final routerProvider = Provider<GoRouter>((ref) {
  // Listen to auth state changes to trigger router redirects
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: RouterRefreshListener(ref),
    redirect: (context, state) {
      final isLoggedIn = authState.isAuthenticated;
      final isLoggingIn = state.matchedLocation == '/login' || state.matchedLocation == '/register';

      if (!isLoggedIn) {
        // Redirect to login if trying to access protected page
        return isLoggingIn ? null : '/login';
      }

      if (isLoggingIn) {
        // Redirect to dashboard if logged in and trying to access login page
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      // Main shell layout housing bottom navigation
      ShellRoute(
        builder: (context, state, child) {
          return MainShellLayout(child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const ProfileScreen(initialTab: 'home'),
          ),
          GoRoute(
            path: '/subscriptions',
            builder: (context, state) => const ProfileScreen(initialTab: 'subscriptions'),
          ),
          GoRoute(
            path: '/author',
            builder: (context, state) => const ProfileScreen(initialTab: 'author'),
          ),
          GoRoute(
            path: '/notifications',
            builder: (context, state) => const ProfileScreen(initialTab: 'notifications'),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(initialTab: 'profile'),
          ),
        ],
      ),
      // Standalone full screen overlays
      GoRoute(
        path: '/book/:id',
        builder: (context, state) {
          final bookId = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
          return BookDetailScreen(bookId: bookId);
        },
      ),
      GoRoute(
        path: '/reader/:bookId',
        builder: (context, state) {
          final bookId = int.tryParse(state.pathParameters['bookId'] ?? '') ?? 0;
          final title = state.uri.queryParameters['title'] ?? 'Book Reader';
          return PdfReaderScreen(bookId: bookId, bookTitle: title);
        },
      ),
      GoRoute(
        path: '/upload',
        builder: (context, state) => const UploadBookScreen(),
      ),
    ],
  );
});

// Simple Listenable wrapper to reactively notify GoRouter on state changes
class RouterRefreshListener extends ChangeNotifier {
  RouterRefreshListener(Ref ref) {
    ref.listen(
      authProvider,
      (_, __) => notifyListeners(),
    );
  }
}
