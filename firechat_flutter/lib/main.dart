import 'package:firechat_flutter/presentation/bloc/chat/chat_bloc.dart';
import 'package:firechat_flutter/presentation/bloc/story/story_bloc.dart';
import 'package:firechat_flutter/presentation/bloc/user/user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'firebase_options.dart';
import 'core/config/fire_chat_settings.dart';
import 'core/di/injection_container.dart';
import 'presentation/bloc/auth/auth_bloc.dart';
import 'presentation/bloc/auth/auth_event.dart';
import 'presentation/bloc/auth/auth_state.dart';
import 'presentation/pages/auth/login_page.dart';
import 'presentation/pages/home/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize dependency injection
  InjectionContainer.instance.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = FireChatSettings.instance;
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>.value(
          value: InjectionContainer.instance.authBloc
            ..add(AuthCheckRequested()),
        ),
        BlocProvider<ChatBloc>.value(
          value: InjectionContainer.instance.chatBloc,
        ),
        BlocProvider<StoryBloc>.value(
          value: InjectionContainer.instance.storyBloc,
        ),
        BlocProvider<UserBloc>.value(
          value: InjectionContainer.instance.userBloc,
        ),
        
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812), // iPhone X design size
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            title: 'FireChat',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: settings.colorScheme,
              useMaterial3: true,
              scaffoldBackgroundColor: settings.backgroundColor,
            ),
            home: BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                if (state is AuthLoading || state is AuthInitial) {
                  return const Scaffold(
                    body: Center(child: CircularProgressIndicator()),
                  );
                }
                if (state is AuthAuthenticated) {
                  return const HomePage();
                }
                return const LoginPage();
              },
            ),
          );
        },
      ),
    );
  }
}
