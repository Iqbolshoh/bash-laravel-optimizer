# ⚡ Bash Laravel Optimizer

![Bash](https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![Laravel](https://img.shields.io/badge/Laravel-FF2D20?style=for-the-badge&logo=laravel&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)

![Bash Laravel Optimizer banner](./banner.png)

An interactive **Bash script** that prepares a Laravel project in one run: it checks your tools, caches config/routes/views, installs Composer and npm dependencies, builds the frontend, optionally migrates and seeds the database and can start `php artisan serve` — all with animated spinners, arrows and a live progress bar in the terminal.

## 📑 Table of Contents

- [✨ Features](#-features)
- [📸 Screenshots](#-screenshots)
- [🚀 Getting Started](#-getting-started)
- [🧭 What the Script Does](#-what-the-script-does)
- [🗂 Structure](#-structure)
- [🛠 Tech Stack](#-tech-stack)
- [🤝 Contributing](#-contributing)
- [📄 License](#-license)
- [📬 Connect with Me](#-connect-with-me)

## ✨ Features

- 🔍 **System check** – detects PHP, Composer, Node.js, npm/Yarn and the Laravel `artisan` file
- 📦 **Composer first** – clears the Composer cache and installs dependencies with an optimized autoloader, so a fresh clone without `vendor/` works
- 🧠 **Project analysis** – reads the Laravel version, creates `.env` from `.env.example` and generates `APP_KEY` when it is empty
- 🧹 **Laravel optimization** – `optimize:clear`, `config:cache`, `route:cache`, `view:cache`, storage permissions and log truncation
- 🎨 **Frontend step** – `npm ci` (or `npm install` / `yarn install`) and the `build` script (Vite) or `prod` script (Laravel Mix)
- 🗄️ **Safe database step** – asks before running **pending** migrations (`migrate`, never `migrate:fresh`) and before seeding
- ▶️ **Dev server** – checks the port first and offers to start `php artisan serve` (port set with `PORT`, default 8000)
- ✅ **Honest results** – every command's real exit code decides ✓ or ✘; output goes to a log file shown on failure
- 🎬 **Animated CLI** – spinner, expanding arrow, bouncing ball, star animation and a progress bar after each section
- ⏱️ **Timing** – total run time, or a clear "stopped" / "finished with N failed step(s)" summary

## 📸 Screenshots

All screenshots are real runs of `optimizer.sh` (v4.3) against a throwaway Laravel 13 app, rendered in a terminal emulator.

| System validation | Composer step (in progress) |
|---|---|
| ![System validation](screenshots/01-system-validation.webp) | ![Composer step](screenshots/02-composer-optimization.webp) |

| Laravel optimization (in progress) | Database prompts |
|---|---|
| ![Laravel optimization](screenshots/03-laravel-optimization.webp) | ![Database prompts](screenshots/04-database-prompts.webp) |

| Full run | Compact 80×24 terminal |
|---|---|
| ![Full run](screenshots/05-full-run.webp) | ![Compact terminal](screenshots/06-compact-terminal.webp) |

| Error: not a Laravel folder | Fresh clone (no `vendor/`, no `.env`) |
|---|---|
| ![Not a Laravel folder](screenshots/07-error-not-laravel.webp) | ![Fresh clone setup](screenshots/08-fresh-clone-setup.webp) |

| A failing frontend build is reported | Dev server on a custom port |
|---|---|
| ![Failed build](screenshots/09-failed-build.webp) | ![Dev server](screenshots/10-dev-server.webp) |

| Port already in use | Existing data is kept after migrating |
|---|---|
| ![Port in use](screenshots/11-port-in-use.webp) | ![Data kept](screenshots/12-data-kept.webp) |

## 🚀 Getting Started

### ✅ Requirements

- 🐧 Linux or WSL with Bash (tested on Ubuntu; macOS is untested)
- 🐘 PHP and Composer
- 🟩 Node.js with npm or Yarn (optional, only for the frontend step)
- 📁 A Laravel project (a fresh clone is fine, the script runs `composer install` first)

### ▶️ Run it

```bash
cd /path/to/your-laravel-app
curl -o optimizer.sh https://raw.githubusercontent.com/Iqbolshoh/bash-laravel-optimizer/main/optimizer.sh
chmod +x optimizer.sh
./optimizer.sh
```

### ⚙️ Options (environment variables)

| Variable | Default | Effect |
|---|---|---|
| `PORT` | `8000` | Port for `php artisan serve`, e.g. `PORT=8080 ./optimizer.sh` |
| `COMPOSER_NO_DEV` | unset | `COMPOSER_NO_DEV=1 ./optimizer.sh` installs without `require-dev` (production); seeders that use factories need the dev packages |
| `TMPDIR` | `/tmp` | Folder for the `bash-laravel-optimizer-*.log` file with every command's output |

> 💡 The script truncates `storage/logs/*.log` and caches config/routes/views. After changing `.env`, run it again or `php artisan config:clear`.

## 🧭 What the Script Does

| # | Step | Commands |
|---|---|---|
| 1 | 🔍 System validation | PHP / Composer / Node.js / npm or Yarn versions, checks for `artisan` and `composer.json` |
| 2 | 📦 Composer | `composer clear-cache`, `composer install --optimize-autoloader`, `composer dump-autoload -o` |
| 3 | 🧠 Project analysis | `php artisan --version`, copies `.env.example` → `.env` if needed, `php artisan key:generate` if `APP_KEY` is empty |
| 4 | 🧹 Laravel optimization | `optimize:clear`, `config:cache`, `route:cache`, `view:cache`, `chmod -R 775 storage bootstrap/cache`, empties `storage/logs/*.log` |
| 5 | 🎨 Frontend | `npm ci` (with a lockfile) or `npm install` / `yarn install`, then `run build` or `run prod` |
| 6 | 🗄️ Database | `php artisan db:monitor`, then on **y**: `migrate --force`, then on **y**: `db:seed --force` |
| 7 | ▶️ Dev server | port check with `ss`/`netstat`, then on **Y**: `php artisan serve --host=127.0.0.1 --port=$PORT` in the background |

## 🗂 Structure

```
bash-laravel-optimizer/
├── optimizer.sh     # the whole tool: animations + optimization steps
├── banner.png       # README banner
├── screenshots/     # terminal screenshots used in this README
├── LICENSE
└── README.md
```

Main functions in `optimizer.sh`:

| Function | Role |
|---|---|
| `print_header`, `print_message`, `update_progress` | Banner, coloured messages and the progress bar |
| `run_step` | Runs a command, logs its output and prints ✓ or ✘ from its exit code |
| `has_npm_script`, `port_in_use` | Helpers for the frontend and server steps |
| `spinner`, `expanding_arrow`, `bouncing_ball`, `star_animation` | Terminal animations |
| `validate_requirements` | Tool and project checks |
| `optimize_composer` | Composer cache, install and autoloader (runs before any `artisan` call) |
| `detect_laravel_version` | Laravel version, `.env` and `APP_KEY` |
| `optimize_laravel`, `build_frontend` | Cache and build steps |
| `handle_database`, `start_development_server` | Database prompts and `artisan serve` |
| `display_final_message` | Total time and the real outcome of the run |

## 🛠 Tech Stack

- 🐚 Bash (ANSI colours, `printf` animations)
- 🐘 Laravel Artisan, Composer
- 🟩 npm / Yarn

## 🤝 Contributing

Contributions are welcome:

1. 🍴 Fork the repository
2. 🌿 Create a branch: `git checkout -b feature/my-idea`
3. 💾 Commit your changes: `git commit -m "feat: my idea"`
4. 📤 Push and open a Pull Request

Ideas: a `--yes` non-interactive mode, a `--dry-run` flag, an option to keep log files.

## 📄 License

Released under the [MIT License](LICENSE).

## 📬 Connect with Me

<div align="center">

[![Website](https://img.shields.io/badge/Website-iqbolshoh.uz-0A66C2?style=for-the-badge&logo=google-chrome&logoColor=white)](https://iqbolshoh.uz)
[![Email](https://img.shields.io/badge/Email-iilhomjonov777%40gmail.com-D14836?style=for-the-badge&logo=gmail&logoColor=white)](mailto:iilhomjonov777@gmail.com)
[![GitHub](https://img.shields.io/badge/GitHub-iqbolshoh-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/iqbolshoh)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-iqbolshoh-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com/in/iqbolshoh)
[![Telegram](https://img.shields.io/badge/Telegram-%2B998997799333-26A5E4?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/+998997799333)
[![WhatsApp](https://img.shields.io/badge/WhatsApp-%2B998997799333-25D366?style=for-the-badge&logo=whatsapp&logoColor=white)](https://wa.me/998997799333)
[![Instagram](https://img.shields.io/badge/Instagram-iqbolshoh.dev-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://instagram.com/iqbolshoh.dev)
[![X](https://img.shields.io/badge/X-iqbolshoh__dev-000000?style=for-the-badge&logo=x&logoColor=white)](https://x.com/iqbolshoh_dev)
[![YouTube](https://img.shields.io/badge/YouTube-iqbolshoh__dev-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@iqbolshoh_dev)

</div>
