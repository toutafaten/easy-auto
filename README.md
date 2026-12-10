# Easy Auto – application client (Flutter)

1. `flutter create easy_auto_client` puis remplacez `lib/` et `pubspec.yaml` par ceux de ce dossier
   (ou copiez ce dossier tel quel et lancez `flutter create .` dedans).
2. `flutter pub get`
3. Dans `lib/core/constants.dart`, vérifiez `apiBase` (même URL que l'app admin).
4. Ajoutez les routes décrites dans `BACKEND_ROUTES.md` à votre `api.php`.
5. `flutter run`

Android : si l'API est en `http://` (pas https), ajoutez
`android:usesCleartextTraffic="true"` dans `<application>` de `AndroidManifest.xml`
et la permission `<uses-permission android:name="android.permission.INTERNET"/>`.
