enum AuthStatus { loading, unauthenticated, authenticated }

class AuthState {
  const AuthState({
    required this.status,
    this.userId,
    this.email,
    this.displayName,
    this.isAdmin = false,
    this.errorMessage,
    this.isSubmitting = false,
  });

  const AuthState.loading() : this(status: AuthStatus.loading);
  const AuthState.unauthenticated({String? errorMessage})
    : this(status: AuthStatus.unauthenticated, errorMessage: errorMessage);
  const AuthState.authenticated({
    String? userId,
    String? email,
    String? displayName,
    bool isAdmin = false,
  }) : this(
         status: AuthStatus.authenticated,
         userId: userId,
         email: email,
         displayName: displayName,
         isAdmin: isAdmin,
       );

  final AuthStatus status;
  final String? userId;
  final String? email;
  final String? displayName;
  final bool isAdmin;
  final String? errorMessage;
  final bool isSubmitting;

  bool get canAccessApp => status == AuthStatus.authenticated;

  AuthState copyWith({
    AuthStatus? status,
    String? email,
    bool? isAdmin,
    String? errorMessage,
    bool? isSubmitting,
    bool clearError = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      userId: userId,
      email: email ?? this.email,
      displayName: displayName,
      isAdmin: isAdmin ?? this.isAdmin,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}
