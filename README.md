# SweetBite Bakery

SweetBite is a responsive Flutter Web bakery storefront with Home, About, Menu,
Gallery, Contact and Cart screens. Dark/light theme selection and cart contents
persist in browser storage. Product and gallery images are loaded from Unsplash.

## Run locally

```powershell
flutter pub get
flutter run -d chrome
```

## Build and deploy

```powershell
flutter build web
```

Deploy the contents of `build/web` to a static host such as Netlify. The app uses
Flutter's hash-based routes, so direct navigation works without server-side route
rewrites.

The contact form and checkout are demonstrations only; they do not send messages
or process payments.
