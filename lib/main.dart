import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/user_provider.dart';
import 'repositories/user_repository.dart';
import 'screens/user_list_screen.dart';

void main() {
  runApp(UserDirectoryApp(repository: DioUserRepository()));
}

class UserDirectoryApp extends StatelessWidget {
  final UserRepository repository;

  const UserDirectoryApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserProvider(repository)..fetchUsers(),
      child: MaterialApp(
        title: 'Directorio de Usuarios',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
        home: const UserListScreen(),
      ),
    );
  }
}
