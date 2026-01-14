import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:news_manager_app/core/splash_page.dart';
import 'package:news_manager_app/features/auth/cubit/auth_cubit.dart';
import 'package:news_manager_app/features/auth/data/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/network/dio_client.dart';
import 'features/news/data/news_api_service.dart';
import 'features/news/data/news_repository.dart';
import 'features/news/cubit/news_cubit.dart';
import 'features/news/presentation/pages/news_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://doymcboikjpytqoclkqf.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRveW1jYm9pa2pweXRxb2Nsa3FmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjgzOTk5NzEsImV4cCI6MjA4Mzk3NTk3MX0.CTdOHP1NChKKIWNYswtLT5WSirlU7OUswLxxuRv8CQc',
  );

  await Future.delayed(Duration(milliseconds: 500));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dio = DioClient.getDio();
    final apiService = NewsApiService(dio);
    final repository = NewsRepository(apiService);
    final authRepo = AuthRepository(Supabase.instance.client);

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit(authRepo)),
        BlocProvider(create: (_) => NewsCubit(repository)..fetchNews()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Aanandi News App',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
        home: const SplashPage(),
      ),
    );
  }
}
