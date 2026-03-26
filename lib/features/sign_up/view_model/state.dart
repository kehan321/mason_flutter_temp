class SignUpState {
  final bool isLoading;
  final String? errorMessage;

  SignUpState({required this.isLoading, this.errorMessage});

  factory SignUpState.initial() => SignUpState(isLoading: false);

  SignUpState copyWith({bool? isLoading, String? errorMessage}) => SignUpState(
    isLoading: isLoading ?? this.isLoading,
    errorMessage: errorMessage,
  );
}
