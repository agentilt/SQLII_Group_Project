## Frontend (React + Vite)

Static showcase for the UCL 2021/22 data model. Data is loaded from `src/data/data.json` (generated from the CSVs) so the site can be hosted on GitHub Pages without a backend.

### Scripts
- `npm run dev` — local development
- `npm run build` — production build to `dist/`
- `npm run preview` — preview the build locally

### GitHub Pages
The Vite `base` is set to `./` for static hosting. To publish to GitHub Pages:
1) `npm run build`
2) Push the contents of `dist/` to your `gh-pages` branch (or use `npx gh-pages -d dist` if you add the `gh-pages` package).
3) Enable Pages for the repo, pointing to the `gh-pages` branch (root).

### Data refresh
Regenerate `src/data/data.json` from the CSVs when the database changes, then rebuild the site.
# React + Vite

This template provides a minimal setup to get React working in Vite with HMR and some ESLint rules.

Currently, two official plugins are available:

- [@vitejs/plugin-react](https://github.com/vitejs/vite-plugin-react/blob/main/packages/plugin-react) uses [Babel](https://babeljs.io/) (or [oxc](https://oxc.rs) when used in [rolldown-vite](https://vite.dev/guide/rolldown)) for Fast Refresh
- [@vitejs/plugin-react-swc](https://github.com/vitejs/vite-plugin-react/blob/main/packages/plugin-react-swc) uses [SWC](https://swc.rs/) for Fast Refresh

## React Compiler

The React Compiler is not enabled on this template because of its impact on dev & build performances. To add it, see [this documentation](https://react.dev/learn/react-compiler/installation).

## Expanding the ESLint configuration

If you are developing a production application, we recommend using TypeScript with type-aware lint rules enabled. Check out the [TS template](https://github.com/vitejs/vite/tree/main/packages/create-vite/template-react-ts) for information on how to integrate TypeScript and [`typescript-eslint`](https://typescript-eslint.io) in your project.
