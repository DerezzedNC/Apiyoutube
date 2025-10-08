# YouTube Playlists Flutter App

Una aplicación Flutter que permite ver y navegar por las playlists de YouTube usando OAuth 2.0.

## 🚀 Características

- ✅ Autenticación OAuth con Google
- ✅ Visualización de playlists de YouTube 
- ✅ Navegación por detalles de playlists
- ✅ Interfaz adaptativa (Material Design 3)
- ✅ Soporte para Android y Desktop

## 🔧 Configuración

### 1. Configurar Google Cloud Console

1. Ve a [Google Cloud Console](https://console.cloud.google.com/)
2. Crea un nuevo proyecto o selecciona uno existente
3. Habilita la **YouTube Data API v3**
4. Ve a **APIs & Services** → **Credentials**
5. Crea un **OAuth client ID** de tipo **"Desktop application"**
6. Copia el Client ID y Client Secret

### 2. Configurar credenciales localmente

1. Crea un archivo `.env` en la raíz del proyecto:
```bash
CLIENT_ID=tu_client_id_aqui
CLIENT_SECRET=tu_client_secret_aqui
API_KEY=tu_api_key_aqui
```

2. Actualiza `lib/main.dart` con tus credenciales reales:
```dart
final clientId = ClientId(
  'TU_CLIENT_ID_AQUI',
  'TU_CLIENT_SECRET_AQUI',
);
```

⚠️ **IMPORTANTE**: Nunca commitees el archivo `.env` o credenciales reales al repositorio.

## 📱 Instalación

```bash
# Clonar el repositorio
git clone https://github.com/DerezzedNC/Apiyoutube.git
cd Apiyoutube

# Instalar dependencias
flutter pub get

# Ejecutar en modo debug
flutter run

# Generar APK
flutter build apk
```

## 🛠️ Tecnologías usadas

- **Flutter** - Framework multiplataforma
- **googleapis_auth** - Autenticación OAuth
- **YouTube Data API v3** - Acceso a playlists
- **Provider** - Gestión de estado
- **GoRouter** - Navegación
- **FlexColorScheme** - Temas Material Design 3

## 📂 Estructura del proyecto

```
lib/
├── main.dart                 # Punto de entrada y configuración
├── src/
│   ├── adaptive_login.dart   # Pantalla de login OAuth
│   ├── adaptive_playlists.dart # Lista de playlists
│   ├── app_state.dart        # Estado de la aplicación
│   ├── playlist_details.dart # Detalles de playlist
│   └── playlists.dart        # Componente de playlists
```

## 🔐 Seguridad

- Las credenciales OAuth están en `.gitignore`
- Usar variables de entorno para producción
- Client secrets nunca deben ser públicos

## 📄 Licencia

Este proyecto está bajo la Licencia MIT.
