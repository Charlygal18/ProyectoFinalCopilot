# Dashboard de Proyectos

Un dashboard interactivo construido con **React**, **TypeScript**, **Vite** y **Recharts** para visualizar métricas de proyectos mediante gráficos dinámicos.

## 🚀 Frameworks y Tecnologías Utilizadas

- **React 19** - Librería de interfaz de usuario
- **TypeScript** - Lenguaje tipado que compila a JavaScript
- **Vite** - Herramienta de construcción y servidor de desarrollo ultra rápido
- **Recharts** - Librería de gráficos basada en React
- **Tailwind CSS** - Framework de CSS utilitario
- **ESLint** - Herramienta de análisis estático de código

## 📋 Requisitos Previos

Asegúrate de tener instalado:
- **Node.js** (versión 16 o superior) - [Descargar aquí](https://nodejs.org/)
- **npm** (incluido con Node.js) o **yarn**

Verifica la instalación ejecutando:
```bash
node --version
npm --version
```

## 📦 Instalación de Dependencias

1. Navega a la carpeta del proyecto:
```bash
cd dashboard-proyecto
```

2. Instala las dependencias utilizando npm:
```bash
npm install
```

O si prefieres usar yarn:
```bash
yarn install
```

## 🏃 Ejecutar el Proyecto

### Modo de Desarrollo

Para iniciar el servidor de desarrollo con recarga en caliente (HMR):

```bash
npm run dev
```

O con yarn:
```bash
yarn dev
```

El servidor estará disponible en `http://localhost:5173`

### Compilar para Producción

Para crear una compilación optimizada:

```bash
npm run build
```

O con yarn:
```bash
yarn build
```

### Vista Previa de Producción

Para visualizar la compilación de producción localmente:

```bash
npm run preview
```

O con yarn:
```bash
yarn preview
```

## 🎯 Características

- 📊 Gráfico de barras: Muestra las tareas completadas por proyecto
- 📈 Gráfico de líneas: Muestra los bugs reportados por proyecto
- 🔄 Componentes reutilizables: `GraficoDeBarras`, `BugsReportedChart`, etc.
- 📱 Diseño responsivo: Se adapta a diferentes tamaños de pantalla
- ⚡ Recarga rápida: Hot Module Replacement (HMR) durante el desarrollo

## 📁 Estructura del Proyecto

```
dashboard-proyecto/
├── src/
│   ├── components/           # Componentes reutilizables
│   │   ├── CompletedTasksChart.tsx
│   │   ├── BugsReportedChart.tsx
│   │   └── GraficoDeBarras.tsx
│   ├── App.tsx               # Componente principal
│   ├── App.css               # Estilos de la aplicación
│   ├── main.tsx              # Punto de entrada
│   └── index.css             # Estilos globales
├── public/                   # Archivos estáticos
├── package.json              # Dependencias del proyecto
├── tsconfig.json             # Configuración de TypeScript
├── vite.config.ts            # Configuración de Vite
└── README.md                 # Este archivo
```

## 🧹 Scripts Disponibles

- `npm run dev` - Inicia el servidor de desarrollo
- `npm run build` - Compila el proyecto para producción
- `npm run preview` - Vista previa de la compilación de producción
- `npm run lint` - Ejecuta ESLint para verificar la calidad del código

## 📝 Notas Adicionales

- Los datos mostrados en el dashboard son simulados. Para usar datos reales, reemplaza la función `fetchProjectMetrics()` en `App.tsx` con llamadas a tu API.
- El proyecto utiliza TypeScript para mayor seguridad de tipos y mejor experiencia de desarrollo.
- ESLint está configurado para mantener la calidad del código.

## 🤝 Contribuciones

Si deseas mejorar este proyecto, siéntete libre de hacer cambios y compartir tus sugerencias.
import reactDom from 'eslint-plugin-react-dom'

export default defineConfig([
  globalIgnores(['dist']),
  {
    files: ['**/*.{ts,tsx}'],
    extends: [
      // Other configs...
      // Enable lint rules for React
      reactX.configs['recommended-typescript'],
      // Enable lint rules for React DOM
      reactDom.configs.recommended,
    ],
    languageOptions: {
      parserOptions: {
        project: ['./tsconfig.node.json', './tsconfig.app.json'],
        tsconfigRootDir: import.meta.dirname,
      },
      // other options...
    },
  },
])
```
