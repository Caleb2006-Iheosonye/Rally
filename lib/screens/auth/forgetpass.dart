import 'package:material_ui/material_ui.dart';


class Forgetpasscreen extends StatefulWidget {
  const Forgetpasscreen({super.key});

  @override
  State<Forgetpasscreen> createState() => _ForgetpasscreenState();
}

class _ForgetpasscreenState extends State<Forgetpasscreen> {
  @override
  Widget build(BuildContext context) {

  final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        leading: 
          IconButton(
            icon: Icon(Icons.chevron_left,size: 28),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                          Text('Reset Password', style: textTheme.headlineLarge),
              SizedBox(height: 24),
              Text(
                'Enter your email and we will send a reset link.',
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
            
            FilledButton(
              onPressed: () {
               
              },
              child: Text('Send Reset Link'),
            ),
       
              
            ],
          ),
        ),
      ),
    );
  }
}
