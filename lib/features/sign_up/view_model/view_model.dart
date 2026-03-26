import 'package:get/get.dart';
import 'package:krp/features/sign_up/view_model/state.dart';

import 'initial_params.dart';

class SignUpViewModel extends GetxController {
  final SignUpInitialParams initialParams;
  SignUpViewModel(this.initialParams);

  final Rx<SignUpState> _state = SignUpState.initial().obs;
  SignUpState get state => _state.value;

  void setLoading(bool value) {
    _state.value = _state.value.copyWith(isLoading: value, errorMessage: null);
  }
}


// provider 
/*
class SignUpViewModel with ChangeNotifier {
  final SignUpInitialParams initialParams;
  SignUpViewModel(this.initialParams);

  SignUpState _state = SignUpState.initial();
  SignUpState get state => _state;

  void setLoading(bool value) {
    _state = _state.copyWith(isLoading: value, errorMessage: null);
    notifyListeners();
  }
}

*/



// with cubit
/*
class SignUpViewModel extends Cubit<SignUpState> {
  final SignUpInitialParams initialParams;
  SignUpViewModel(this.initialParams) : super(SignUpState.initial());

  void setLoading(bool value) {
    emit(state.copyWith(isLoading: value, errorMessage: null));
  }
}
*/