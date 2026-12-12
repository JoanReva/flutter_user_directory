import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_user_directory/models/user.dart';
import 'package:flutter_user_directory/providers/user_provider.dart';
import 'package:flutter_user_directory/repositories/user_repository.dart';

class FakeUserRepository implements UserRepository {
  final List<User> users;
  final Exception? error;

  FakeUserRepository({this.users = const [], this.error});

  @override
  Future<List<User>> getUsers() async {
    if (error != null) throw error!;
    return users;
  }
}

User _sampleUser(int id, String name) => User(
  id: id,
  name: name,
  username: 'user$id',
  email: 'user$id@test.com',
  phone: '555-000$id',
  website: 'test.com',
  companyName: 'Test Co',
  street: 'Calle $id',
  suite: 'Int $id',
  city: 'CDMX',
  zipcode: '01000',
);

void main() {
  test('carga usuarios y filtra por nombre', () async {
    final repo = FakeUserRepository(
      users: [_sampleUser(1, 'Leanne Graham'), _sampleUser(2, 'Ervin Howell')],
    );
    final provider = UserProvider(repo);

    await provider.fetchUsers();

    expect(provider.state, ViewState.loaded);
    expect(provider.filteredUsers.length, 2);

    provider.setQuery('ervin');
    expect(provider.filteredUsers.length, 1);
    expect(provider.filteredUsers.first.name, 'Ervin Howell');
  });

  test('cambia a estado error si falla el repositorio', () async {
    final repo = FakeUserRepository(error: ApiException('Sin conexión'));
    final provider = UserProvider(repo);

    await provider.fetchUsers();

    expect(provider.state, ViewState.error);
    expect(provider.error, 'Sin conexión');
  });
}
