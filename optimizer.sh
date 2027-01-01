#!/bin/bash

# 🚀 Bash Laravel Optimizer
# Version: 4.3
# Purpose: Supercharge Laravel projects with rich animations and optimizations
# Author: Iqbolshoh
# Github: https://github.com/Iqbolshoh
#
# Environment variables:
#   PORT=8000           port for `php artisan serve`
#   COMPOSER_NO_DEV=1   install Composer packages without require-dev (production)

# ANSI Color Codes for Vibrant Output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
ORANGE='\033[0;33m'
PURPLE='\033[0;35m'
NC='\033[0m'

# Global Variables
SCRIPT_NAME="Bash Laravel Optimizer"
VERSION="4.3"
LARAVEL_VERSION=""
START_TIME=$(date +%s)
TOTAL_STEPS=0
COMPLETED_STEPS=0
SKIPPED_STEPS=0
FAILED_STEPS=0
SERVER_PORT="${PORT:-8000}"
LOG_FILE="${TMPDIR:-/tmp}/bash-laravel-optimizer-$(date +%Y%m%d-%H%M%S).log"

# Enhanced Animation Frames
SPINNER_FRAMES=("⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏")
ARROW_FRAMES=("=>   " "==>  " "===> " "====>" " ===>" "  ==>" "   =>")
BALL_FRAMES=("( ●    )" "(  ●   )" "(   ●  )" "(    ● )" "(     ●)" "(    ● )" "(   ●  )" "(  ●   )")
STAR_FRAMES=("✧" "✦" "✶" "✷" "✸" "✹" "✺" "✻")

# Print header with version
print_header() {
    clear 2>/dev/null
    echo -e "${PURPLE}"
    cat <<'BANNER'
  _                          _    ___       _   _       _
 | |   __ _ _ _ __ ___ _____| |  / _ \ _ __| |_(_)_ __ (_)______ _ _
 | |__/ _` | '_/ _` \ V / -_) | | (_) | '_ \  _| | '  \| |_ / -_) '_|
 |____\__,_|_| \__,_|\_/\___|_|  \___/| .__/\__|_|_|_|_|_/__\___|_|
                                      |_|
BANNER
    echo -e "${NC}"
    echo -e "${BLUE}🚀 $SCRIPT_NAME v$VERSION 🚀${NC}"
    echo -e "${CYAN}Optimizing your Laravel project with cinematic experience...${NC}\n"
    echo -e "${YELLOW}▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔${NC}\n"
}

# Print formatted message with animation
print_message() {
    local type=$1 message=$2 duration=${3:-0}
    case $type in
        header)
            # Close the previous section with its progress line
            [ $TOTAL_STEPS -gt 0 ] && update_progress
            echo -e "\n${BLUE}▄■ ${message} ■▄${NC}"
            [ "$duration" -gt 0 ] && spinner "${CYAN}Preparing${NC}" "$duration"
            ;;
        success)
            echo -e "${GREEN}✓ ${message}${NC}"
            ((COMPLETED_STEPS++))
            ;;
        warning)
            echo -e "${YELLOW}⚠ ${message}${NC}"
            ((SKIPPED_STEPS++))
            ;;
        failed)
            echo -e "${RED}✘ ${message}${NC}"
            ((FAILED_STEPS++))
            ;;
        error)
            echo -e "${RED}✘ Error: ${message}${NC}"
            display_final_message failed
            exit 1
            ;;
        info)
            echo -e "${CYAN}ℹ ${message}${NC}"
            ;;
        task)
            echo -e "${MAGENTA}• ${message}${NC}"
            ;;
        complete)
            star_animation "${GREEN}${message}" 2
            ;;
    esac
}

# Display progress of the finished steps on its own line
update_progress() {
    local total=$((TOTAL_STEPS - SKIPPED_STEPS))
    local done_steps=$((COMPLETED_STEPS + FAILED_STEPS))
    local progress=$(( (done_steps * 100) / (total > 0 ? total : 1) ))
    [ $progress -gt 100 ] && progress=100

    echo -ne "${ORANGE}Progress: [${NC}"
    for ((i=0; i<progress/2; i++)); do echo -ne "${GREEN}■${NC}"; done
    for ((i=progress/2; i<50; i++)); do echo -ne "${RED}■${NC}"; done
    echo -e "${ORANGE}] ${progress}%${NC}"
}

# Run a command, keep its output in the log file and report the real result
run_step() {
    local ok_message=$1 fail_message=$2
    shift 2
    echo "\$ $*" >>"$LOG_FILE"
    if "$@" >>"$LOG_FILE" 2>&1; then
        print_message success "$ok_message"
        return 0
    fi
    print_message failed "$fail_message (details: $LOG_FILE)"
    return 1
}

# Display spinner animation with message
spinner() {
    local message=$1
    local duration=$2
    local start_time
    start_time=$(date +%s)
    local frame_index=0

    while [ $(( $(date +%s) - start_time )) -lt "$duration" ]; do
        printf "\r${message} ${SPINNER_FRAMES[$frame_index]}"
        frame_index=$(( (frame_index + 1) % ${#SPINNER_FRAMES[@]} ))
        sleep 0.1
    done
    printf "\r\033[K"
}

# Display expanding arrow animation
expanding_arrow() {
    local message=$1
    local duration=$2
    local start_time
    start_time=$(date +%s)
    local frame_index=0

    while [ $(( $(date +%s) - start_time )) -lt "$duration" ]; do
        printf "\r${message} ${ARROW_FRAMES[$frame_index]}"
        frame_index=$(( (frame_index + 1) % ${#ARROW_FRAMES[@]} ))
        sleep 0.2
    done
    printf "\r\033[K"
}

# Display bouncing ball animation
bouncing_ball() {
    local message=$1
    local duration=$2
    local start_time
    start_time=$(date +%s)
    local frame_index=0

    while [ $(( $(date +%s) - start_time )) -lt "$duration" ]; do
        printf "\r${message} ${BALL_FRAMES[$frame_index]}"
        frame_index=$(( (frame_index + 1) % ${#BALL_FRAMES[@]} ))
        sleep 0.2
    done
    printf "\r\033[K"
}

# Display star animation for completion
star_animation() {
    local message=$1
    local duration=$2
    local start_time
    start_time=$(date +%s)
    local frame_index=0

    while [ $(( $(date +%s) - start_time )) -lt "$duration" ]; do
        printf "\r${message} ${STAR_FRAMES[$frame_index]} "
        frame_index=$(( (frame_index + 1) % ${#STAR_FRAMES[@]} ))
        sleep 0.2
    done
    echo -e "${NC}\n"
}

# Check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check whether a package.json script exists
has_npm_script() {
    node -e "process.exit(((require('./package.json').scripts || {})[process.argv[1]]) ? 0 : 1)" "$1" 2>/dev/null
}

# Check whether a TCP port is already listening
port_in_use() {
    local port=$1
    if command_exists ss; then
        ss -ltn 2>/dev/null | awk '{print $4}' | grep -Eq "[:.]${port}\$"
    elif command_exists netstat; then
        netstat -ltn 2>/dev/null | awk '{print $4}' | grep -Eq "[:.]${port}\$"
    else
        return 1
    fi
}

# Validate system requirements
validate_requirements() {
    print_message header "System Validation" 1
    ((TOTAL_STEPS+=5))

    # Check PHP
    bouncing_ball "${CYAN}Checking PHP installation" 1
    if command_exists php; then
        php_version=$(php -r 'echo PHP_MAJOR_VERSION.".".PHP_MINOR_VERSION;' 2>/dev/null)
        print_message success "PHP $php_version detected"
    else
        print_message error "PHP is not installed"
    fi

    # Check Composer
    bouncing_ball "${CYAN}Checking Composer installation" 1
    if command_exists composer; then
        composer_version=$(composer --version 2>/dev/null | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -n 1)
        print_message success "Composer $composer_version detected"
    else
        print_message error "Composer is not installed"
    fi

    # Check Node.js
    bouncing_ball "${CYAN}Checking Node.js installation" 1
    if command_exists node; then
        node_version=$(node -v)
        print_message success "Node.js $node_version detected"
    else
        print_message warning "Node.js is not installed (optional for frontend)"
    fi

    # Check npm/yarn
    bouncing_ball "${CYAN}Checking package managers" 1
    if command_exists npm; then
        npm_version=$(npm -v)
        print_message success "npm v$npm_version detected"
    elif command_exists yarn; then
        yarn_version=$(yarn -v)
        print_message success "Yarn v$yarn_version detected"
    else
        print_message warning "No package manager found (npm/yarn required for frontend)"
    fi

    # Check Laravel project
    bouncing_ball "${CYAN}Verifying Laravel project" 1
    if [ -f "artisan" ] && [ -f "composer.json" ]; then
        print_message success "Laravel project detected"
    else
        print_message error "Not in a Laravel project root (artisan not found)"
    fi

    if ! [[ "$SERVER_PORT" =~ ^[0-9]+$ ]] || [ "$SERVER_PORT" -lt 1 ] || [ "$SERVER_PORT" -gt 65535 ]; then
        print_message error "PORT must be a number between 1 and 65535"
    fi
}

# Optimize Composer (runs first, artisan needs vendor/)
optimize_composer() {
    print_message header "Composer Optimization" 1
    ((TOTAL_STEPS+=3))

    # Clear cache
    expanding_arrow "${CYAN}Clearing Composer cache" 3
    run_step "Composer cache cleared" "Could not clear the Composer cache" \
        composer clear-cache

    # Install dependencies (set COMPOSER_NO_DEV=1 to skip require-dev)
    expanding_arrow "${CYAN}Installing dependencies" 5
    run_step "Dependencies installed" "Composer install failed" \
        composer install --optimize-autoloader --no-interaction \
        || print_message error "Composer dependencies are required to continue"

    # Optimize autoloader
    expanding_arrow "${CYAN}Optimizing autoloader" 2
    run_step "Autoloader optimized" "Autoloader optimization failed" \
        composer dump-autoload -o
}

# Detect Laravel version and prepare .env
detect_laravel_version() {
    print_message header "Project Analysis" 1
    ((TOTAL_STEPS+=2))

    expanding_arrow "${CYAN}Detecting Laravel version" 2
    LARAVEL_VERSION=$(php artisan --version 2>/dev/null | grep -oE '[0-9]+\.[0-9]+' | head -n 1)

    if [ -n "$LARAVEL_VERSION" ]; then
        print_message success "Laravel v$LARAVEL_VERSION detected"
    else
        print_message error "Failed to detect Laravel version (run: php artisan --version)"
    fi

    # Check .env file
    bouncing_ball "${CYAN}Checking environment configuration" 1
    if [ -f ".env" ]; then
        print_message success ".env file found"
    elif [ -f ".env.example" ]; then
        cp .env.example .env
        print_message success "Created .env file from .env.example"
    else
        print_message warning ".env file not found and no .env.example to copy"
    fi

    # An empty APP_KEY makes every request fail, generate one
    if [ -f ".env" ] && grep -Eq '^APP_KEY=\s*$' .env; then
        ((TOTAL_STEPS+=1))
        run_step "Application key generated" "Could not generate APP_KEY" \
            php artisan key:generate --force --no-interaction
    fi
}

# Optimize Laravel
optimize_laravel() {
    print_message header "Laravel Optimization" 1
    ((TOTAL_STEPS+=6))

    # Clear optimizations
    expanding_arrow "${CYAN}Clearing existing optimizations" 3
    run_step "Optimizations cleared" "optimize:clear failed" \
        php artisan optimize:clear --no-interaction

    # Cache config
    expanding_arrow "${CYAN}Caching configuration" 2
    run_step "Configuration cached" "config:cache failed" \
        php artisan config:cache --no-interaction

    # Cache routes
    expanding_arrow "${CYAN}Caching routes" 2
    run_step "Routes cached" "route:cache failed" \
        php artisan route:cache --no-interaction

    # Cache views
    expanding_arrow "${CYAN}Caching views" 2
    run_step "Views cached" "view:cache failed" \
        php artisan view:cache --no-interaction

    # Fix permissions
    bouncing_ball "${CYAN}Adjusting file permissions" 2
    run_step "Permissions adjusted" "Could not change storage permissions" \
        chmod -R 775 storage bootstrap/cache

    # Clear logs
    bouncing_ball "${CYAN}Clearing log files" 1
    [ -d "storage/logs" ] && find storage/logs -type f -name "*.log" -exec truncate -s 0 {} \; 2>/dev/null
    print_message success "Logs cleared"
}

# Build frontend assets
build_frontend() {
    print_message header "Frontend Optimization" 1

    if [ ! -f "package.json" ]; then
        print_message warning "No package.json found (skipping frontend build)"
        return
    fi

    local manager=""
    command_exists npm && manager="npm"
    [ -z "$manager" ] && command_exists yarn && manager="yarn"
    if [ -z "$manager" ] || ! command_exists node; then
        print_message warning "No package manager found (skipping frontend build)"
        return
    fi
    ((TOTAL_STEPS+=2))

    # Laravel + Vite uses "build", older Laravel Mix projects use "prod"
    local build_script=""
    if has_npm_script build; then
        build_script="build"
    elif has_npm_script prod; then
        build_script="prod"
    fi

    expanding_arrow "${CYAN}Installing $manager dependencies" 5
    if [ "$manager" = "npm" ] && [ -f "package-lock.json" ]; then
        run_step "npm dependencies installed" "npm ci failed" npm ci --no-audit --no-fund || return
    elif [ "$manager" = "npm" ]; then
        run_step "npm dependencies installed" "npm install failed" npm install --no-audit --no-fund || return
    else
        run_step "Yarn dependencies installed" "yarn install failed" yarn install || return
    fi

    if [ -z "$build_script" ]; then
        print_message warning "package.json has no \"build\" or \"prod\" script (skipping build)"
        return
    fi

    expanding_arrow "${CYAN}Building frontend assets" 7
    run_step "Frontend assets built ($manager run $build_script)" "Frontend build failed" \
        "$manager" run "$build_script"
}

# Database operations
handle_database() {
    print_message header "Database Operations" 1

    # Check database connection
    bouncing_ball "${CYAN}Checking database connection" 2
    if php artisan db:monitor >/dev/null 2>&1; then
        ((TOTAL_STEPS+=3))
        print_message success "Database connection successful"

        # Runs only pending migrations, existing tables and data are kept
        read -p "$(echo -e "${YELLOW}Run pending database migrations? (y/N): ${NC}")" run_migrations
        if [[ "$run_migrations" =~ ^[yY]([eE][sS])?$ ]]; then
            expanding_arrow "${CYAN}Running migrations" 5
            if run_step "Database migrated" "Migrations failed" \
                php artisan migrate --force --no-interaction; then
                read -p "$(echo -e "${YELLOW}Run database seeding? (y/N): ${NC}")" run_seeding
                if [[ "$run_seeding" =~ ^[yY]([eE][sS])?$ ]]; then
                    expanding_arrow "${CYAN}Seeding database" 3
                    run_step "Database seeded" "Seeding failed" \
                        php artisan db:seed --force --no-interaction
                else
                    print_message warning "Database seeding skipped"
                fi
            else
                print_message warning "Database seeding skipped"
            fi
        else
            print_message warning "Database migrations skipped"
            print_message warning "Database seeding skipped"
        fi
    else
        ((TOTAL_STEPS+=1))
        print_message warning "Database connection failed (skipping migrations)"
    fi
}

# Start development server
start_development_server() {
    print_message header "Development Server" 1
    ((TOTAL_STEPS+=1))

    bouncing_ball "${CYAN}Checking port availability" 1
    if port_in_use "$SERVER_PORT"; then
        print_message warning "Port $SERVER_PORT is already in use (server not started, try PORT=8080)"
        return
    fi

    read -p "$(echo -e "${YELLOW}Start development server on port $SERVER_PORT? (Y/n): ${NC}")" start_server
    if [[ "$start_server" =~ ^[nN][oO]?$ ]]; then
        print_message warning "Server startup skipped"
        return
    fi

    expanding_arrow "${CYAN}Starting development server" 2
    nohup php artisan serve --host=127.0.0.1 --port="$SERVER_PORT" >>"$LOG_FILE" 2>&1 &
    SERVER_PID=$!
    sleep 2
    if kill -0 $SERVER_PID 2>/dev/null; then
        print_message success "Server started at http://127.0.0.1:$SERVER_PORT (PID: $SERVER_PID)"
        echo -e "${GREEN}Stop server with: kill $SERVER_PID${NC}"
    else
        print_message failed "Failed to start server (details: $LOG_FILE)"
    fi
}

# Show execution time and the real outcome
display_final_message() {
    local status=${1:-done}
    local end_time
    end_time=$(date +%s)
    local duration=$((end_time - START_TIME))
    local minutes=$((duration / 60))
    local seconds=$((duration % 60))
    local took="${seconds}s"
    [ $minutes -gt 0 ] && took="${minutes}m ${seconds}s"

    [ "$status" != "failed" ] && update_progress
    echo -e "\n${PURPLE}▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔${NC}\n"

    if [ "$status" = "failed" ]; then
        echo -e "${RED}Optimization stopped after ${took}. Fix the error above and run the script again.${NC}"
        [ -s "$LOG_FILE" ] && echo -e "${CYAN}Command output: $LOG_FILE${NC}"
        echo
        return
    fi

    if [ $FAILED_STEPS -gt 0 ]; then
        echo -e "${YELLOW}⚠ Finished in ${took} with $FAILED_STEPS failed step(s).${NC}"
        echo -e "${CYAN}Command output: $LOG_FILE${NC}\n"
        return
    fi

    print_message complete "Optimization completed in ${took}"
    echo -e "${BLUE}🚀 Your Laravel project is now fully optimized! 🚀${NC}"
    echo -e "${CYAN}Thank you for using $SCRIPT_NAME v$VERSION${NC}\n"
}

# Main execution
print_header
validate_requirements
optimize_composer
detect_laravel_version
optimize_laravel
build_frontend
handle_database
start_development_server
display_final_message
