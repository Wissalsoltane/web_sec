# Laravel XSS Security Lab

## 1. Project Overview

Laravel XSS Security Lab is an educational web application developed using the Laravel framework to demonstrate Cross-Site Scripting (XSS) vulnerabilities and understand how they can be prevented.

The application provides two modes: a vulnerable mode and a secure mode, allowing users to compare unsafe and safe handling of user input.

This project is designed for cybersecurity learning and practical web security demonstrations.

## 2. Features

### Vulnerable Mode

- Accepts user input through a search form.
- Displays user input as raw HTML.
- Demonstrates how an attacker can inject malicious HTML or JavaScript.
- Includes practical XSS demonstrations:
  - Alert Popup.
  - Website Defacement.
  - Browser Redirection.

### Secure Mode

- Displays user input as plain text using Laravel's automatic HTML escaping.
- Prevents injected HTML and JavaScript from being interpreted by the browser.
- Demonstrates a safer approach to handling user input.

### Security Components

- Custom Security Headers Middleware.
- Content Security Policy (CSP) configuration.
- Protection-related HTTP security headers.

**Note:** The Security Headers middleware is implemented but is not currently enabled in the application configuration.

## 3. Technologies Used

- PHP 8.3+
- Laravel 13
- HTML5
- CSS3
- JavaScript
- Blade Template Engine
- SQLite
- Laragon

## 4. Requirements

Make sure the following tools are installed before running the project:

- Windows 10 or later.
- Laragon with PHP 8.3 or later.
- Composer.
- SQLite PHP extensions (`pdo_sqlite` and `sqlite3`).

## 5. Installation and Setup

### Step 1: Get the Project

Clone or extract the project into Laragon's `www` directory.

Example:

```text
C:\laragon\www\laravel-xss-lab
```

### Step 2: Run the Setup Script

1. Open Laragon.
2. Open Laragon Terminal.
3. Navigate to the project directory:

```bash
cd C:\laragon\www\laravel-xss-lab
```

4. Run the setup script:

```bash
setup.bat
```

### Automatic Setup

The setup script automatically performs the following tasks:

- Installs Laravel dependencies using `composer install`.
- Creates the `.env` file from `.env.example` if it does not exist.
- Creates the SQLite database file.
- Generates the Laravel application key.
- Clears cached configuration.
- Runs database migrations.
- Starts the Laravel development server.

**Note:** The script does not overwrite an existing `.env` file or replace an existing application key.

### Step 3: Open the Application

Once the server starts, open your browser and visit:

http://127.0.0.1:8000

To stop the server, press `Ctrl + C` in the terminal.

## 6. How to Use the Application

1. Open the application in your browser.
2. Select **Vulnerable** to demonstrate XSS behavior.
3. Enter normal text or use the demonstration buttons.
4. Observe how injected content is interpreted by the browser.
5. Select **Secure** to compare the protected behavior.
6. Repeat the same tests and observe how the input is displayed as plain text.
