# labsim-web

Sitio del proyecto LabSim: https://labsim.tecmedhub.org (se publica en la raíz del subdominio).
El backend sigue en tmeduca.org/labsim/backend.

- `sitio/`: lo que se publica (portada, Conoce más, manuales en línea, FisioAccess).
- `folleto/`: folleto de dos páginas (`folleto.html` → `labsim-folleto.pdf` con Chromium).
- `hacer_manual_web.py`: arma `sitio/manual/<estudiante|docente>/` desde `docs/manual/` del repo de la app (`../LabSim` o `LABSIM_REPO`).

Estado del proyecto, decisiones y pendientes: [docs/plataforma-labsim.md en Debaq/LabSim](https://github.com/Debaq/LabSim/blob/main/docs/plataforma-labsim.md).
