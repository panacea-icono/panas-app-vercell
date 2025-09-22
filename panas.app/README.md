# panas.app

Next.js 14 + TypeScript + Tailwind. Hospedado en Vercel.

## Desarrollo
```bash
npm install
npm run dev
```

## Variables de entorno
- NEXT_PUBLIC_API_BASE_TOKEN
- NEXT_PUBLIC_API_BASE_ASSETS

## Deploy en Vercel
1. `npm i -g vercel` (o usar Vercel Desktop)
2. `vercel` en la carpeta del proyecto, sigue el login y selecciona scope
3. `vercel --prod` para producción
4. En Dashboard > Domains, añade `panas.app`
5. (Opcional) Configura subdominios y rewrites si usas proyectos separados.

## Build local
```bash
npm run build
npm start
```
