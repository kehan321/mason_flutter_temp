import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../view_model/view_model.dart';

class SignUpView extends StatefulWidget {
  final SignUpViewModel viewModel;

  const SignUpView({super.key, required this.viewModel});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  @override
  void dispose() {
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;
    return Obx(
      () => Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (vm.state.isLoading) ...[
                const CircularProgressIndicator(),
                const SizedBox(height: 16),
              ],
              Text(vm.state.isLoading ? 'Loading...' : 'Sign Up'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => vm.setLoading(!vm.state.isLoading),
                child: Text(
                  vm.state.isLoading ? 'Set Loading False' : 'Set Loading True',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
