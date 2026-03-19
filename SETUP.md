# CF-Tech - Sitio Web Corporativo

## Requisitos
- Node.js 18+
- npm

## Instalacion

```bash
npm install
```

## Comandos

| Comando | Descripcion |
|---|---|
| `npm run dev` | Inicia servidor local en http://localhost:4321 |
| `npm run build` | Genera build de produccion en `./dist` |
| `npm run preview` | Preview del build de produccion |

## Stack
- Astro 5
- Tailwind CSS 3
- Deploy: Vercel

## Estructura
```
src/
  components/   # Componentes reutilizables
  layouts/      # Layout principal
  pages/        # Paginas (index.astro)
  styles/       # Estilos globales
public/         # Assets estaticos (logo, favicon, imagenes)
```
