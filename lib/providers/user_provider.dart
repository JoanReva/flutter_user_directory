import 'package:flutter/foundation.dart';

import '../models/user.dart';
import '../repositories/user_repository.dart';

enum ViewState { loading, loaded, error }

class UserProvider extends ChangeNotifier {
  final UserRepository _repository;

  UserProvider(this._repository);

  ViewState _state = ViewState.loading;
  List<User> _users = [];
  String _query = '';
  String? _error;

  ViewState get state => _state;
  String get query => _query;
  String? get error => _error;

  List<User> get filteredUsers {
    final text = _query.trim().toLowerCase();
    if (text.isEmpty) return _users;
    return _users.where((u) => u.name.toLowerCase().contains(text)).toList();
  }

  Future<void> fetchUsers({bool isRefresh = false}) async {
    if (!isRefresh) {
      _state = ViewState.loading;
      _error = null;
      notifyListeners();
    }

    try {
      _users = await _repository.getUsers();
      _state = ViewState.loaded;
      _error = null;
    } on ApiException catch (e) {
      _error = e.message;
      _state = ViewState.error;
    } catch (_) {
      _error = 'Ocurrió un error al cargar los usuarios.';
      _state = ViewState.error;
    }

    notifyListeners();
  }

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }
}
