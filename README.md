# FastAPI + React Dev Container

Ein fertig konfigurierter [Dev Container](https://containers.dev/) für die Entwicklung von Full-Stack-Anwendungen mit **FastAPI** (Backend) und **React** (Frontend). Ideal zum schnellen Start neuer Projekte in VS Code oder GitHub Codespaces – ohne lokale Python-/Node-Installation.

## ✨ Features

- 🐍 **Python 3** mit virtueller Umgebung (`/opt/venv`) für das FastAPI-Backend
- ⚛️ **Node.js 22** für das React-Frontend (via Vite)
- 📦 Automatisches Scaffolding von Backend und Frontend beim ersten Start
- 🔌 Port `8000` wird automatisch weitergeleitet (FastAPI)
- 🧩 Vorinstallierte VS-Code-Extensions für Python und JavaScript/React

## 🧱 Enthaltene Extensions

| Extension | Zweck |
|---|---|
| `ms-python.python` | Python-Sprachunterstützung |
| `ms-python.debugpy` | Python-Debugging |
| `ms-python.vscode-pylance` | Type-Checking & IntelliSense |
| `dbaeumer.vscode-eslint` | JavaScript/React Linting |
| `esbenp.prettier-vscode` | Code-Formatierung |

## 🚀 Verwendung

### Voraussetzungen

- [Docker](https://www.docker.com/)
- [Visual Studio Code](https://code.visualstudio.com/) mit der [Dev Containers Extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)

### Setup

1. Repository klonen:
   ```bash
   git clone https://github.com/lopikama/fast-api-react-dev-container.git
   cd fast-api-react-dev-container
   ```
2. In VS Code öffnen und mit **„Reopen in Container“** (oder über die Command Palette: `Dev Containers: Reopen in Container`) starten.
3. Der Container baut automatisch das Image und führt anschließend `.devcontainer/setup.sh` aus. Dabei wird:
   - ein `backend/`-Verzeichnis mit einer minimalen FastAPI-App angelegt (falls noch nicht vorhanden)
   - ein `frontend/`-Verzeichnis mit einem Vite-React-Projekt angelegt (falls noch nicht vorhanden)
   - alle Backend- und Frontend-Abhängigkeiten installiert

### Backend starten

```bash
cd backend
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

Die API ist danach unter [http://localhost:8000](http://localhost:8000) erreichbar.

### Frontend starten

```bash
cd frontend
npm run dev
```

> Hinweis: Nur Port `8000` (Backend) wird im Dev Container standardmäßig weitergeleitet. Für den Vite-Dev-Server (Standard: Port `5173`) ggf. `forwardPorts` in `.devcontainer/devcontainer.json` ergänzen.

## 📁 Projektstruktur

```
.
├── .devcontainer/
│   ├── devcontainer.json   # Dev-Container-Konfiguration
│   ├── dockerfile          # Basis-Image (node:22-alpine + Python)
│   └── setup.sh            # Scaffolding- und Setup-Skript
├── backend/                # wird automatisch generiert (nicht versioniert)
└── frontend/                # wird automatisch generiert (nicht versioniert)
```

`backend/` und `frontend/` sind in der `.gitignore` ausgeschlossen, da sie beim ersten Container-Start automatisch erzeugt werden.

## 🛠️ Anpassung

- **Backend-Abhängigkeiten**: `backend/requirements.txt` bearbeiten und Container neu bauen bzw. `pip install -r backend/requirements.txt` erneut ausführen.
- **Frontend-Template**: In `.devcontainer/setup.sh` kann der Vite-Template-Parameter (`--template react`) angepasst werden, z. B. zu `react-ts` für TypeScript.
- **Weitere Ports**: In `devcontainer.json` unter `forwardPorts` ergänzen.

## 📄 Lizenz

Für dieses Repository ist aktuell keine Lizenz hinterlegt. Bitte bei Bedarf eine `LICENSE`-Datei ergänzen.
