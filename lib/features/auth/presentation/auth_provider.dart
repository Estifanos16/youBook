import 'package:flutter_riverpod/flutter_riverpod.dart';

// ─── Auth User Model ───────────────────────────────────────────────────────────
class AuthUser {
  final int id;
  final String name;
  final String email;
  final bool isPremium;
  final int streakDays;
  final bool registeredAsAuthor;
  final double balanceUsd;
  final String token;

  const AuthUser({
    required this.id,
    required this.name,
    required this.email,
    required this.isPremium,
    required this.streakDays,
    required this.registeredAsAuthor,
    required this.balanceUsd,
    required this.token,
  });

  AuthUser copyWith({
    bool? isPremium,
    bool? registeredAsAuthor,
    double? balanceUsd,
    int? streakDays,
  }) {
    return AuthUser(
      id: id,
      name: name,
      email: email,
      isPremium: isPremium ?? this.isPremium,
      streakDays: streakDays ?? this.streakDays,
      registeredAsAuthor: registeredAsAuthor ?? this.registeredAsAuthor,
      balanceUsd: balanceUsd ?? this.balanceUsd,
      token: token,
    );
  }
}

// ─── Auth State ────────────────────────────────────────────────────────────────
class AuthState {
  final AuthUser? user;
  final bool isLoading;
  final String? error;

  const AuthState({
    this.user,
    this.isLoading = false,
    this.error,
  });

  bool get isAuthenticated => user != null;

  AuthState copyWith({
    AuthUser? user,
    bool? isLoading,
    String? error,
    bool clearUser = false,
    bool clearError = false,
  }) {
    return AuthState(
      user: clearUser ? null : (user ?? this.user),
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Auth Notifier ─────────────────────────────────────────────────────────────
class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState();

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, clearError: true);
    await Future.delayed(const Duration(milliseconds: 800));

    if (email.trim().isEmpty || password.trim().isEmpty) {
      state = state.copyWith(isLoading: false, error: 'Email and password are required.');
      return false;
    }

    if (!email.contains('@')) {
      state = state.copyWith(isLoading: false, error: 'Please enter a valid email address.');
      return false;
    }

    // Mock successful login — replace with Dio call when backend is ready
    state = AuthState(
      user: AuthUser(
        id: 1,
        name: 'Alex Vance',
        email: email.trim(),
        isPremium: false,
        streakDays: 5,
        registeredAsAuthor: false,
        balanceUsd: 15.00,
        token: 'mock_jwt_token_xyz_2026',
      ),
    );
    return true;
  }

  Future<bool> register(String name, String email, String password) async {
    state = state.copyWith(isLoading: true, clearError: true);
    await Future.delayed(const Duration(milliseconds: 1000));

    if (name.trim().isEmpty || email.trim().isEmpty || password.trim().isEmpty) {
      state = state.copyWith(isLoading: false, error: 'All fields are required.');
      return false;
    }

    if (password.length < 6) {
      state = state.copyWith(isLoading: false, error: 'Password must be at least 6 characters.');
      return false;
    }

    // Mock successful registration — replace with Dio call when backend is ready
    state = AuthState(
      user: AuthUser(
        id: 2,
        name: name.trim(),
        email: email.trim(),
        isPremium: false,
        streakDays: 0,
        registeredAsAuthor: false,
        balanceUsd: 15.00,
        token: 'mock_jwt_token_new_user',
      ),
    );
    return true;
  }

  void logout() => state = const AuthState();

  void clearError() => state = state.copyWith(clearError: true);

  void becomeAuthor() {
    final user = state.user;
    if (user == null) return;
    state = state.copyWith(user: user.copyWith(registeredAsAuthor: true));
  }

  void buyPremium() {
    final user = state.user;
    if (user == null || user.balanceUsd < 4.99) return;
    state = state.copyWith(
      user: user.copyWith(isPremium: true, balanceUsd: user.balanceUsd - 4.99),
    );
  }

  void cancelPremium() {
    final user = state.user;
    if (user == null) return;
    state = state.copyWith(user: user.copyWith(isPremium: false));
  }

  void addFunds(double amount) {
    final user = state.user;
    if (user == null) return;
    state = state.copyWith(user: user.copyWith(balanceUsd: user.balanceUsd + amount));
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────
final authProvider = NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
