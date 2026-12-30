import 'package:material_ui/material_ui.dart';

import 'package:sign_in_button/sign_in_button.dart';
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {

    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Create an account', style: textTheme.headlineLarge),
              SizedBox(height: 24),
              Text(
                'It takes under a minute.',
                style: textTheme.bodyMedium,
              ),
              SizedBox(height: 16),
                TextFormField(
                decoration: InputDecoration(
                  labelText: 'Full name',
                  hintText: 'John Doe',
                ),
              ),
                   SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  hintText: 'example@gmail.com',
                ),
              ),
              SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Password',
                  hintText: 'Enter your password',
                ),
              ),
                  SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                    onPressed: () {
                   Navigator.pushNamed(context, '/forgetPass');
                    },
                    child: const Text('Forgot Password?'),
                  ),
                ),
                    SizedBox(height: 16),
            FilledButton(
              onPressed: () {
                  Navigator.pushNamed(context, '/signup');
              },
              child: Text('Create Account'),
            ),
             SizedBox(height: 16),
               Align(
                alignment: Alignment.center,
                child: Text('or', style: textTheme.bodySmall,),),
                 SizedBox(height: 16),
                       SizedBox(
                  height: 40,
                  width: double.infinity,
                  child: SignInButton(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    Buttons.google,
                    onPressed: () {},
                  ),
                  ),
                   SizedBox(height: 24),
                   Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                       Text('Have an account?', style: textTheme.bodySmall,),
                    TextButton(
                    onPressed: () {
                   Navigator.pushNamed(context, '/login');
                    },
                    child: const Text('Log in'),
                  ),
                   
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
