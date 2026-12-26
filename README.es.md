# Antigravity de principiante a práctica de proyecto - Listados de código

[English](README.md) | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [Deutsch](README.de.md) | Español

## Sobre este libro

Las herramientas de autocompletado te ayudan a escribir código; una plataforma de agentes trabaja por ti: acepta una tarea completa, la descompone por sí misma, la ejecuta, la revisa y al final te entrega un trabajo aceptable. Este libro gira en torno a esta ruta de trabajo de agentes de Google Antigravity; cuatro volúmenes y 20 capítulos convierten el conocimiento de la plataforma, el modelo de ejecución, los puntos de entrada de ingeniería y la práctica de proyectos en ingeniería reproducible y verificable: cada capítulo tiene al menos un entregable reproducible (tabla comparativa, tarjeta de decisión, lista de comprobación, SOP, script), y el volumen 4 usa un proyecto real de Next.js —un módulo vertical de «auditoría de permisos a nivel de inquilino + informes de cumplimiento» de la plataforma de identidad— para recorrer de principio a fin cada una de las dos entradas, CLI y extensión de IDE.

Este libro está escrito para ingenieros y desarrolladores independientes que quieren pasar del «autocompletado conversacional» a «entregar proyectos reales con una plataforma de agentes», y también para lectores de nivel inicial a intermedio atraídos por tutoriales gratuitos pero bloqueados por la documentación en inglés y la fricción del acceso a la red. El libro asume experiencia básica de desarrollo (saber usar la línea de comandos y entender Git) y al menos una experiencia práctica con herramientas de código con IA; no enseña programación desde cero.

Al terminar el libro, te llevas una cadena de trabajo completa de doble entrada: una lista de comprobación de aceptación del entorno, una de límites de seguridad del proyecto, una tabla de clasificación de riesgos de comandos y un SOP personal de aceptación, además de todo el conjunto de prácticas reproducibles del proyecto transversal del volumen 4, desde la selección, el esqueleto y la implementación hasta la conciliación de regresión y la retrospectiva de las dos superficies: cada paso cierra con un recibo de aceptación; lo que se hizo, se hizo, y lo que no, el libro da el camino de diagnóstico.

## Características del libro

- Un proyecto transversal real que atraviesa las dos entradas: el vehículo del proyecto es un repositorio real en operación de una familia de productos SaaS (forma Next.js), referenciado por versiones congeladas; cada capítulo tiene un entregable verificable, y los tutoriales gratuitos no pueden dar esta profundidad.
- Cada capítulo indica versión y fecha medidas: la plataforma ha tenido dos versiones mayores en 13 meses, cualquier paso de UI tiene vida media; el comportamiento en el texto tiene como fuente última la documentación oficial: los libros envejecen, los métodos no.
- Cada capítulo tiene entregables claros: tablas comparativas, tarjetas de decisión, listas de comprobación, SOP, scripts. Al terminar cada capítulo tendrás una cosa más reproducible en tu propio entorno; los puntos clave del entorno se midieron antes de escribir, y lo no medido se señala con honestidad.
- Los datos reales hablan: todas las cifras de coste y cuota del libro provienen de registros reales de consumo (sin estimaciones), y los límites no medidos se registran honestamente con su marca, sin rellenar con conclusiones de nivel de script.
- Los lectores de herramientas vecinas también pueden empezar sin fricción: quienes usan Claude Code o Cursor pueden trasladar directamente el método de doble entrada y el SOP de aceptación del libro a su propia cadena de herramientas.

## Repositorios de ejemplo

- saas-identity-platform-nextjs (vehículo del proyecto transversal del volumen 4): https://github.com/zcqiand/saas-identity-platform-nextjs
- lab-management-system-nextjs (vehículo de los proyectos de verificación por capítulo): https://github.com/zcqiand/lab-management-system-nextjs
- Paquete de entrega complementario del libro: los entregables ejecutables y documentos del proyecto transversal se publican con el libro; consulta la explicación del capítulo 20 del volumen 4 para saber cómo obtenerlos.

## Sobre los listados de código

Todos los listados de código del libro están recogidos en este directorio y corresponden a los bloques de título «Listado N-M» del manuscrito.

### Entorno de ejecución

```bash
- Sistema operativo: Windows 11 (entorno medido: Windows 11 24H2); las versiones y fechas medidas de las dos entradas, CLI y extensión de IDE, siguen los puntos anotados en el registro de instalación del capítulo 2.
- Pila tecnológica de los repositorios de ejemplo: Next.js 15, React 19, capa de datos PostgreSQL (mediante Drizzle ORM); consulta el README de cada repositorio para cómo iniciar los repositorios de ejemplo.
- Límite sin conexión: las lecturas previas medidas del libro provienen de registros reales de consumo del autor; los repositorios de ejemplo se inician según el README tras clonarlos en local; lo no medido se explica honestamente en el texto con marcas.
```

### Estructura de directorios

```
src/
├── 代码清单2-* … 代码清单19-*   # Capítulos 2-19, 10 archivos de listado en total (denominación «代码清单N-M_ 描述.扩展名»)
└── extracted_code_manifest.json   # Índice de todos los listados (title/lang/chapter_file/line/extracted_file/source)
```
