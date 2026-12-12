import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_user_directory/models/user.dart';

void main() {
  test('User.fromJson parsea correctamente un usuario completo', () {
    final json = {
      'id': 1,
      'name': 'Leanne Graham',
      'username': 'Bret',
      'email': 'Sincere@april.biz',
      'phone': '1-770-736-8031 x56442',
      'website': 'hildegard.org',
      'address': {
        'street': 'Kulas Light',
        'suite': 'Apt. 556',
        'city': 'Gwenborough',
        'zipcode': '92998-3874',
      },
      'company': {'name': 'Romaguera-Crona'},
    };

    final user = User.fromJson(json);

    expect(user.id, 1);
    expect(user.name, 'Leanne Graham');
    expect(user.email, 'Sincere@april.biz');
    expect(user.phone, '1-770-736-8031 x56442');
    expect(user.companyName, 'Romaguera-Crona');
    expect(user.fullAddress, 'Kulas Light, Apt. 556, Gwenborough, 92998-3874');
  });

  test('User.fromJson maneja company y address nulos sin fallar', () {
    final json = {
      'id': 2,
      'name': 'Ervin Howell',
      'email': 'Shanna@melissa.tv',
      'company': null,
      'address': null,
    };

    final user = User.fromJson(json);

    expect(user.id, 2);
    expect(user.companyName, 'Sin empresa');
    expect(user.fullAddress, 'No especificada');
    expect(user.phone, '');
  });
}
