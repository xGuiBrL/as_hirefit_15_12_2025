# HireFit

HireFit es una aplicación Flutter profesional para analizar CVs y compararlos con ofertas laborales, proporcionando feedback honesto sobre la compatibilidad. Diseñada con una interfaz moderna y SaaS-like, inspirada en herramientas como LinkedIn, Notion y Linear.

## Características

- **Subida de CV**: Soporta archivos PDF y DOCX con interfaz de tarjeta central y estados visuales.
- **Análisis de Ofertas**: Procesa texto de ofertas laborales con campo de texto mejorado y contador de caracteres.
- **Análisis de Compatibilidad**: Calcula match score con indicador circular dinámico y proporciona recomendaciones detalladas.
- **Modo Crudo**: Opcional para feedback directo y realista, con toggle mejorado.
- **Interfaz Profesional**: Tema claro con paleta azul/teal, jerarquía visual con tarjetas, animaciones suaves y branding completo.
- **Dashboard de Análisis**: Vista tipo dashboard con progreso circular, secciones organizadas y colores dinámicos (verde/amarillo/rojo).

## Diseño y UX

- **Paleta de Colores**: Azul primario (#1976D2), teal secundario (#009688), fondos claros (#FAFAFA) para alta legibilidad.
- **Jerarquía Visual**: Títulos grandes, tarjetas elevadas, padding consistente y tipografía clara.
- **Animaciones**: Transiciones suaves con AnimatedSwitcher, estados de carga y micro-interacciones.
- **Branding**: Logo integrado en AppBar y íconos del launcher generados automáticamente.
- **Componentes**: Botones elevados, campos de texto con bordes personalizados, indicadores circulares para scores.

## Arquitectura

La app sigue MVVM estrictamente con:

- **Models**: CVModel, JobOfferModel, MatchResultModel, AnalysisMessageModel
- **ViewModels**: UploadCvViewModel, JobOfferViewModel, AnalysisViewModel, SettingsViewModel
- **Views**: UploadCvView, JobOfferView, AnalysisResultView, SettingsView
- **Services**: ResumeParserService, SemanticSimilarityService, ClassificationService
- **Utils**: API constants, Theme, Text styles, Message mapper

## APIs Utilizadas

- **Extracción de Texto de CVs**: Apache Tika Server (http://localhost:9998/tika) - Open source, sin API key.
- **Similitud Semántica**: Hugging Face Inference API (sentence-transformers/all-MiniLM-L6-v2) - Gratuito.
- **Clasificación de Match**: Lógica local basada en score (Bajo/Medio/Alto).

## Instalación

1. Clona el repositorio.
2. Ejecuta `flutter pub get`.
3. Configura las claves API en `lib/utils/api_constants.dart`.
4. Ejecuta `flutter pub run flutter_launcher_icons` para generar íconos del launcher.
5. Instala y ejecuta Apache Tika Server: Descarga de https://tika.apache.org/download.html y ejecuta `java -jar tika-server.jar` en puerto 9998.
6. Ejecuta `flutter run`.

## Configuración de APIs

Actualiza `lib/utils/api_constants.dart` con tus claves API reales.

## Dependencias Adicionales

- `percent_indicator`: Para indicadores circulares de progreso.
- `flutter_launcher_icons`: Para generación automática de íconos del launcher.

## Notas

- Los servicios ahora usan Apache Tika para extracción de texto y Hugging Face para similitud semántica, sin costos.
- Asegúrate de que Apache Tika Server esté corriendo en localhost:9998.
- Para fuentes personalizadas, agrega archivos de fuente y actualiza `pubspec.yaml`.
- El tema claro asegura legibilidad y apariencia profesional para demos y uso académico.

## Licencia

Este proyecto es para fines académicos y demostrativos.

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
