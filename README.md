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
- 🧠 **Project analysis** – reads the Laravel version from `php artisan --version` and creates `.env` from `.env.example` when it is missing
- 🧹 **Laravel optimization** – `optimize:clear`, `config:cache`, `route:cache`, `view:cache`, storage permissions and log truncation
- 📦 **Composer step** – clears the Composer cache, installs dependencies with an optimized autoloader
- 🎨 **Frontend step** – installs npm (or Yarn) packages and runs the production build
- 🗄️ **Database step** – checks the connection and asks before migrating and seeding
- ▶️ **Dev server** – offers to start `php artisan serve` on `127.0.0.1:8000`
- 🎬 **Animated CLI** – spinner, expanding arrow, bouncing ball, star animation and a 50-cell progress bar
- ⏱️ **Timing** – prints the total run time at the end

## 📸 Screenshots

All screenshots are real runs of `optimizer.sh` (v4.2) against a throwaway Laravel 13 app, rendered in a terminal emulator.

| System validation | Laravel optimization (in progress) |
|---|---|
| ![System validation](screenshots/01-system-validation.webp) | ![Laravel optimization](screenshots/02-laravel-optimization.webp) |

| Composer step (in progress) | Database prompts |
|---|---|
| ![Composer step](screenshots/03-composer-optimization.webp) | ![Database prompts](screenshots/04-database-prompts.webp) |

| Full run | Compact 80×24 terminal |
|---|---|
| ![Full run](screenshots/05-full-run.webp) | ![Compact terminal](screenshots/06-compact-terminal.webp) |

| Error: not a Laravel folder | Error: fresh clone without `vendor/` |
|---|---|
| ![Not a Laravel folder](screenshots/07-error-not-laravel.webp) | ![Fresh clone](screenshots/08-error-fresh-clone.webp) |

## 🚀 Getting Started

### ✅ Requirements

- 🐧 Linux or WSL with Bash and GNU `grep` (the script uses `grep -P`)
- 🐘 PHP and Composer
- 🟩 Node.js with npm or Yarn (optional, only for the frontend step)
- 📁 A Laravel project with its `vendor/` folder already installed

### ▶️ Run it

```bash
cd /path/to/your-laravel-app
curl -o optimizer.sh https://raw.githubusercontent.com/Iqbolshoh/bash-laravel-optimizer/main/optimizer.sh
chmod +x optimizer.sh
./optimizer.sh
```

> ⚠️ Try it on a copy of your project first. Read the notes in the next section before answering **y** to the database question.

## 🧭 What the Script Does

| # | Step | Commands |
|---|---|---|
| 1 | 🔍 System validation | `php -v`, `composer --version`, `node -v`, `npm -v` / `yarn -v`, checks for `artisan` |
| 2 | 🧠 Project analysis | `php artisan --version`, copies `.env.example` → `.env` if needed |
| 3 | 🧹 Laravel optimization | `optimize:clear`, `config:cache`, `route:cache`, `view:cache`, `chmod -R 775 storage bootstrap/cache`, empties `storage/logs/*.log` |
| 4 | 📦 Composer | `composer clear-cache`, `composer install --optimize-autoloader --no-dev`, `composer dump-autoload -o` |
| 5 | 🎨 Frontend | `npm ci` + `npm run prod` (or `yarn install` + `yarn prod`) |
| 6 | 🗄️ Database | `php artisan db:monitor`, then on **y**: `migrate:fresh --force`, then on **y**: `db:seed --force` |
| 7 | ▶️ Dev server | `php artisan serve --host=127.0.0.1 --port=8000` in the background |

📝 Notes on the current version (v4.2):

- The database question runs `migrate:fresh`, which **drops every table** before migrating.
- Command output is hidden and each step prints ✓ even if the command failed (for example, new Laravel apps have a `build` script, not `prod`).
- The Laravel version is read before Composer runs, so a fresh clone without `vendor/` stops with an error.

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
| `spinner`, `expanding_arrow`, `bouncing_ball`, `star_animation` | Terminal animations |
| `validate_requirements` | Tool and project checks |
| `detect_laravel_version` | Laravel version + `.env` |
| `optimize_laravel`, `optimize_composer`, `build_frontend` | Cache, dependency and build steps |
| `handle_database`, `start_development_server` | Database prompts and `artisan serve` |
| `display_final_message` | Total time and goodbye message |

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

Ideas: a `--yes` non-interactive mode, a configurable port, macOS support without `grep -P`.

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
