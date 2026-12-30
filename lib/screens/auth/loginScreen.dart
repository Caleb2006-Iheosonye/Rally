import 'package:material_ui/material_ui.dart';
import 'package:rally/component/touchable_opacity.dart';
import 'package:rally/theme/app_theme.dart';
import 'package:sign_in_button/sign_in_button.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final extraColors = Theme.of(context).extension<AppExtraColors>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome back', style: textTheme.headlineLarge),
              SizedBox(height: 24),
              Text(
                'Log in to continue your streak.',
                style: textTheme.bodyMedium,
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
                   Navigator.pushNamed(context, '/homePage');
              },
              child: Text('Log In'),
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
                       Text('New here?', style: textTheme.bodySmall,),
                    TextButton(
                    onPressed: () {
                   Navigator.pushNamed(context, '/signup');
                  
                 
                    },
                    child: const Text('Create account'),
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
