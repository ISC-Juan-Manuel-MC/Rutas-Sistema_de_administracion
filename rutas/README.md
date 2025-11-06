# 🚌 Rutas — Sistema de administración

Sistema de administración y gestión de usuarios para el **transporte público de Zamora**, desarrollado con **Flutter** y **Supabase**.  
Permite gestionar usuarios, editar información del sistema y mantener una interfaz adaptable tanto para escritorio como dispositivos móviles.

---

## 🚀 Características principales

- **Flutter + Supabase** como backend y almacenamiento de datos.  
- **CRUD completo de usuarios** (crear, leer, actualizar, eliminar).  
- **Panel de configuración** para editar el nombre de la sucursal en tiempo real.  
- **Diseño responsive**, con menú lateral colapsable en pantallas pequeñas.  
- **Arquitectura limpia**, con separación en capas (`core`, `datos`, `presentacion`, `widgets`).  
- **Constantes centralizadas** para URL, claves y nombres del sistema.  

---

## 🧩 Estructura del proyecto

lib/
├── core/ # Núcleo del sistema
│ ├── cliente_supabase.dart # Inicialización de Supabase
│ └── constantes.dart # Constantes globales
│ └── validadores.dart # funciones que validan datos de los modales/formularios
│
├── datos/ # Capa de acceso a datos
│ └── scripts/ # Folder de script sql
│ │ └── configuraciones.txt # script para crear y popular la tabla de configuraciones
│ │ └── usuarios.txt # script para crear y popular la tabla de usuarios
│ ├── servicio_configuracion.dart # Lógica para configuración del sistema
│ └── servicio_usuarios.dart # CRUD de usuarios
│
├── presentacion/ # Capa visual (UI)
│ ├── layout/
│ │ └── pagina_principal.dart # Layout principal con menú lateral
│ └── paginas/
│ ├── pagina_usuarios.dart # Pantalla principal de usuarios
│ └── pagina_configuracion.dart # Pantalla de configuración
│
├── widgets/ # Componentes reutilizables
│ ├── tarjeta_usuario.dart # Tarjeta de presentación de cada usuario
│ └── modal_usuario.dart # Modal para agregar / editar usuarios
│
├── app.dart  # Definición de la clase principal AppRutas y configuración del MaterialApp
└── main.dart # Punto de entrada de la aplicación; inicializa Supabase y ejecuta AppRutas


---

## ⚙️ Instalación y configuración

### 1️⃣ Requisitos previos

- [Flutter SDK](https://flutter.dev/docs/get-started/install) 3.0 o superior  
- [Supabase](https://supabase.com/) con un proyecto creado  
- Acceso a internet

---

### 2️⃣ Configurar Supabase

En tu panel de Supabase, crea las siguientes tablas:

#### 🗂 Tabla `configuracion`

```sql
create table if not exists configuracion (
  id uuid primary key default gen_random_uuid(),
  clave text unique not null,
  valor text not null,
  fecha_actualizacion timestamp with time zone default now()
);

insert into configuracion (clave, valor)
values
  ('nombre_sucursal', 'Sistema de transporte público de Zamora')
on conflict (clave) do nothing;

```

#### 🗂 Tabla usuarios

```sql
create table if not exists usuarios (
  id uuid primary key default gen_random_uuid(),
  nombre text not null,
  correo text not null unique,
  fecha_registro timestamp with time zone default now()
);

insert into usuarios (nombre, correo)
values
  ('Juan Pérez', 'juan@example.com'),
  ('María López', 'maria@example.com')
on conflict (correo) do nothing;
```

### 3️⃣ Configurar las constantes

Edita el archivo lib/core/constantes.dart y coloca los valores de tu proyecto Supabase:
class Constantes {
  static const String supabaseUrl = 'https://<tu-proyecto>.supabase.co';
  static const String supabaseAnonKey = '<tu-clave-anon>';
  static const String nombreSistema = 'Rutas — Sistema de administración';
}

### 4️⃣ Instalar dependencias

Ejecuta en la raíz del proyecto:
flutter pub get

Dependencias principales:
| Paquete                 | Uso                   |
| ----------------------- | --------------------- |
| `supabase_flutter`      | Conexión con Supabase |
| `flutter/material.dart` | UI principal          |

### 5️⃣ Ejecutar la aplicación

flutter run

La app abrirá la pantalla principal con:
- Un menú lateral con opciones de “Gestión de usuarios” y “Configuración”.
- Un banner superior con el nombre de la sucursal (editable desde la configuración).

## 🧠 Flujo funcional

1. Al iniciar, la app obtiene desde **Supabase**:
   - El **nombre de la sucursal** (tabla `configuracion`).
   - La lista de **usuarios** (tabla `usuarios`).

2. El usuario puede:
   - **Agregar / editar usuarios** mediante un modal reutilizable.
   - **Eliminar usuarios**, con confirmación.
   - **Actualizar el nombre de la sucursal**, reflejado automáticamente en la cabecera.

3. Todos los cambios se almacenan y reflejan en tiempo real en **Supabase**.

---

## 🧱 Arquitectura y buenas prácticas

- **Core** → Configuración base y constantes globales.  
- **Datos** → Capa de acceso a Supabase.  
- **Presentación** → UI estructurada y reactiva.  
- **Widgets** → Componentes reutilizables y desacoplados.  

Cada capa tiene responsabilidades bien definidas para asegurar mantenibilidad y escalabilidad.
