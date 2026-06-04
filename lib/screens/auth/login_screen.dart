import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../widgets/custom_button.dart';
import '../../constants/app_colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  PhoneNumber _phoneNumber = PhoneNumber(isoCode: 'US');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Welcome to Hike & Trek',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Login using your phone number to discover hikes and treks near you.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 32),
              InternationalPhoneNumberInput(
                onInputChanged: (phone) {
                  _phoneNumber = phone;
                },
                onInputValidated: (_) {},
                selectorConfig: const SelectorConfig(
                  selectorType: PhoneInputSelectorType.DROPDOWN,
                ),
                ignoreBlank: false,
                autoValidateMode: AutovalidateMode.disabled,
                textFieldController: _phoneController,
                initialValue: _phoneNumber,
                formatInput: true,
                inputDecoration: InputDecoration(
                  hintText: 'Phone Number',
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: AppColors.border),
                  ),
                ),
                selectorTextStyle: const TextStyle(
                  color: AppColors.textPrimary,
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  signed: true,
                  decimal: false,
                ),
              ),
              const SizedBox(height: 24),
              BlocConsumer<AuthBloc, AuthState>(
                listener: (context, state) {
                  if (state.status == AuthStatus.authenticated) {
                    Navigator.of(context).pushReplacementNamed('/home');
                  }
                },
                builder: (context, state) {
                  return CustomButton(
                    label: 'Continue',
                    loading: state.status == AuthStatus.loading,
                    onPressed: state.status == AuthStatus.loading
                        ? null
                        : () {
                            final completePhone =
                                _phoneNumber.phoneNumber ??
                                _phoneController.text.trim();
                            if (completePhone.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Please enter a phone number'),
                                ),
                              );
                              return;
                            }
                            context.read<AuthBloc>().add(
                              AuthLoginRequested(completePhone),
                            );
                          },
                  );
                },
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed('/home');
                  },
                  child: const Text('Skip login and explore demo'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
