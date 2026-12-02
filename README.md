# labsim-web

Sitio del proyecto LabSim: https://labsim.tecmedhub.org (se publica en la raíz del subdominio).
El backend sigue en tmeduca.org/labsim/backend.

- `sitio/`: lo que se publica.
  - `index.html`: portada de LabSim, laboratorios de simulación (LabSim ORL, FisioAccess, Labyrinthus 3D y trainHIT; los dos últimos viven en tecmedhub.org/labyrinthus3d/ y tecmedhub.org/trainhit/).
  - `orl/`: LabSim ORL, el simulador clínico (nombre provisorio), con `conoce/` y `manual/`.
  - `fisioaccess/`: FisioAccess.
  - `conoce/` y `manual/` en la raíz solo redirigen a `orl/` (enlaces viejos).
- `og/tarjeta.html` + `hacer_og.sh`: tarjetas de vista previa al compartir (`sitio/img/og-labsim.jpg`, `og-orl.jpg`, `og-fisioaccess.jpg`, 1200×630).
- `folleto/`: folleto de dos páginas (`folleto.html` → `labsim-folleto.pdf` con Chromium).
- `hacer_manual_web.py`: arma `sitio/orl/manual/<estudiante|docente>/` desde `docs/manual/` del repo de la app (`../LabSim` o `LABSIM_REPO`).

Estado del proyecto, decisiones y pendientes: [docs/plataforma-labsim.md en Debaq/LabSim](https://github.com/Debaq/LabSim/blob/main/docs/plataforma-labsim.md).
