# World Gym App

Sistema multiplataforma (Android y Web) para la automatización de agendas, servicios y control de usuarios en **World Gym**, Pueblo Nuevo, Chincha, Ica. Proyecto final del curso Desarrollo de Sistemas Multiplataforma, Universidad Privada San Juan Bautista.

## Problema

World Gym gestionaba las reservas por WhatsApp y las anotaba en un cuaderno. La aplicación centraliza ese registro, muestra los cupos en tiempo real y envía recordatorios a los socios.

## Funcionalidades

- Registro e inicio de sesión con Firebase Authentication y formularios validados.
- Reservas de equipos: crear, consultar, editar y cancelar, con cupos en tiempo real.
- Reglas de negocio: una reserva por hora y día, horarios de 6:00 a 21:00, duración de 60 minutos y hasta 30 días de anticipación.
- Datos en Cloud Firestore con copia local en SQLite para consultar sin conexión (Android).
- Recordatorio 30 minutos antes de cada reserva.
- Rutinas personalizadas según el objetivo del socio: masa muscular, definición, fuerza y resistencia.
- Catálogo de ejercicios obtenido de la API pública wger.
- Español e inglés, con el idioma elegido guardado en el dispositivo.
- Carnet QR del socio, foto de perfil y gráfica de reservas de los próximos 7 días.

## En desarrollo

- Panel del administrador (gestión de equipos, rutinas, horarios y clases).
- Control de asistencia con escáner de QR.
- Migración de equipos y rutinas a Cloud Firestore.

## Arquitectura

MVVM con capa de servicios y estado con Provider.

```
lib/
├── core/          configuración, tema, rutas y traducciones
├── l10n/          textos en español e inglés
├── models/        Usuario, Equipo, Reserva, Rutina, Ejercicio
├── repositories/  equipos y rutinas
├── services/      Firebase Auth, Firestore, SQLite, wger, notificaciones
├── viewmodels/    lógica y estado de cada pantalla
└── views/         pantallas
```

## Tecnologías

Flutter y Dart, Firebase (Authentication y Cloud Firestore), SQLite (`sqflite`), `provider`, `go_router`, `http`, `flutter_local_notifications`, `qr_flutter`, `image_picker`, `fl_chart`, `shared_preferences` y `flutter_localizations`.

## Cómo ejecutarlo

Requisitos: Flutter instalado y un proyecto de Firebase propio con Authentication (correo y contraseña) y Cloud Firestore activados.

```powershell
flutter pub get
flutterfire configure
flutter gen-l10n
flutter run -d chrome
```

Para Android: `flutter run -d <id del dispositivo>`.

## Pruebas

```powershell
flutter test
```

## Generar el APK

```powershell
flutter build apk --release
```

El archivo queda en `build/app/outputs/flutter-apk/app-release.apk`.

## Integrantes

- Rivera Padilla, Marlon Imanol
- Salhuana Quispe, Víctor Andrés
- Quispe Flores, Angelina Jolie

Docentes: Mg. Claudio Jesús Ibarra Ríos y Mg. Julio Genaro Meléndez Ramos.