# Flutter User Directory

Aplicación Flutter que consulta la API pública de [JSONPlaceholder](https://jsonplaceholder.typicode.com/users) para listar usuarios, buscarlos por nombre y consultar su detalle.

## Cómo ejecutar

Necesitas Flutter con Dart compatible con `^3.13.3`, un dispositivo o emulador configurado y conexión a Internet.

Desde la raíz del proyecto, instala las dependencias e inicia la aplicación:

```bash
flutter pub get
flutter run
```

## Pruebas

```bash
flutter test
```

Las pruebas unitarias cubren la conversión de JSON a `User`, el filtrado por nombre y el estado de error cuando falla el repositorio.

## Estructura del proyecto

- `lib/models/` contiene el modelo de usuario.
- `lib/repositories/` contiene el acceso a la API.
- `lib/providers/` gestiona el estado del directorio.
- `lib/screens/` contiene las pantallas de lista y detalle.
- `test/` contiene las pruebas unitarias.

## Decisiones tomadas

- **Dio** permite centralizar la URL base, los tiempos de espera y el manejo de errores de red en el repositorio.
- **Provider con `ChangeNotifier`** gestiona los estados de carga, éxito y error, así como la búsqueda y la recarga.
- **Separación de responsabilidades.** Los widgets muestran los datos y responden a las interacciones. `UserProvider` depende de la interfaz `UserRepository`, lo que permite usar un repositorio simulado en las pruebas sin consultar la API.
- **Búsqueda local.** El filtro se aplica a la lista ya descargada. Al deslizar hacia abajo, la aplicación vuelve a consultar la API.
