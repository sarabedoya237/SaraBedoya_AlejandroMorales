# Proyecto App Monedas – Flutter + Spring Boot

Aplicación móvil desarrollada en **Flutter** que consume una API REST creada en **Spring Boot**. Incluye **login**, **generación y validación de token**, **listado de monedas** y **consulta de cambios por periodo**.

---

# Estructura del Proyecto

```
app_monedas/
   ├── flutter/         → Aplicación móvil Flutter
   └── api_monedas/     → API REST con Spring Boot
   README.md
```

---

#  Tecnologías Utilizadas

## Frontend – Flutter
- Flutter 3.x
- Dart
- HTTP package
- Shared Preferences
- Android Emulator

## Backend – Spring Boot
- Spring Boot 3.5.8
- Spring Web
- Spring Data JPA
- H2 Database
- Autenticación manual por token

---

# Flujo de Autenticación

1. La app envía usuario y contraseña al endpoint:
```
GET /api/usuarios/validar/{usuario}/{clave}
```

2. La API responde:
```json
{ "token": "TOKEN1234XYZ" }
```

3. Flutter guarda el token en SharedPreferences.

4. Las peticiones siguientes incluyen:
```
Authorization: Bearer TOKEN1234XYZ
```

5. El backend valida el token en cada endpoint protegido.

---

# Endpoints de la API

## 1. Login
```
GET /api/usuarios/validar/{usuario}/{clave}
```
**Ejemplo de respuesta:**
```json
{
  "token": "TOKEN1234XYZ"
}
```

---

## 2. Listar Monedas (requiere token)
```
GET /api/monedas/listar
```
Headers:
```
Authorization: Bearer TOKEN1234XYZ
```

---

## 3. Consultar Cambios por Periodo (requiere token)
```
POST /api/monedas/listarporperiodo
```

Body:
```json
{
  "idMoneda": 1,
  "fechaInicio": "2024-01-01",
  "fechaFin": "2024-01-10"
}
```

Headers:
```
Authorization: Bearer TOKEN1234XYZ
Content-Type: application/json
```

---

# Cómo Ejecutar el Proyecto

## 1. Iniciar el Backend (Spring Boot)

Abrir una terminal dentro de:
```
app_monedas/api_monedas
```
Ejecutar:
```
mvn spring-boot:run
```
El servidor inicia en:
```
http://localhost:8080
```

---

## 2. Iniciar la App Móvil (Flutter)

Abrir una terminal dentro de:
```
app_monedas/flutter
```
Ejecutar:
```
flutter pub get
flutter run
```
Asegúrate de tener un **emulador Android** encendido.

---

# Credenciales de Prueba

Usuario:
```
admin
```

Clave:
```
123
```

Token generado:
```
TOKEN1234XYZ
```

---

# Descripción General de la App

### Pantalla de Login
Validación mediante API y guardado de token.

### Pantalla de Monedas
- Listado de monedas
- Selección de moneda
- Selección de fechas
- Consulta de variaciones

### Manejo de errores
- Token inválido
- Fechas vacías
- Sin conexión
- Errores del backend



