sealed class AuthStates {}

class AuthInit extends AuthStates {}

class AuthSuccess extends AuthStates {
  final String email;
  AuthSuccess({required this.email});
}

class AuthError extends AuthStates {
  final String message;
  AuthError({required this.message});
}
