# Auri - Mobile App (Flutter) 📱💬

Aplicación móvil multiplataforma desarrollada en **Flutter (Dart)** que actúa como la interfaz de cliente principal para el asistente virtual Auri. Esta app gestiona la experiencia de usuario, la captura de audio y la comunicación en tiempo real con los microservicios de inteligencia artificial y bases de datos.

## 🚀 Tecnologías y Características

*   **Framework:** Flutter (Dart) para desarrollo multiplataforma nativo.
*   **Arquitectura:** Diseño modular enfocado en la separación de responsabilidades (controladores de sesión, servicios de audio, STT y TTS).
*   **Gestión de Estado y Datos:** Integración con servicios backend y almacenamiento local de sesiones.
*   **Multimedia:** Módulos dedicados a la grabación de voz y reproducción de audio optimizados para la interacción fluida con Whisper y RVC.

## 📂 Estructura del Proyecto

El código fuente está organizado bajo la siguiente estructura modular en `lib/auri/`:

*   `voice/`: Contiene los controladores y servicios encargados de la captura de audio, gestión de sesiones de voz y motores de procesamiento híbridos.
*   `ui/`: Vistas y componentes de la interfaz de usuario orientados a una experiencia conversacional intuitiva.

## 🔒 Notas de Configuración y Seguridad

*   **Credenciales y Secretos:** Los archivos de configuración con credenciales privadas para servicios de Google / Firebase (`service_account.json`) han sido excluidos de este repositorio público mediante `.gitignore` para cumplir con las políticas de seguridad de la infraestructura.

---
*Desarrollado por [Martin Stward Mendez Mayorga](https://github.com/MartinMM30)*
