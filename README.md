# Firebase Studio Template: Node.js (Node/Bun) & Golang

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT) A template repository for jumpstarting application development within Firebase Studio, utilizing a powerful combination of Node.js (compatible with both Node and Bun runtimes) and Golang for backend services.

---

## 🚀 Overview

This template provides a structured starting point for projects that leverage Firebase's backend capabilities alongside custom server-side logic written in Node.js and/or Golang. It's designed to streamline the setup process and encourage best practices.

---

## ✨ Features

- **Firebase Integration:** Pre-configured for easy deployment and interaction with Firebase services (e.g., Authentication, Firestore, Cloud Functions, Hosting).
- **Node.js Backend:**
  - Support for both **Node.js** and the **Bun** runtime.
  - Example directory structure for organizing your Node.js code (e.g., functions, routes, services).
  - Basic `package.json` setup with common dependencies (you can customize this).
- **Golang Services:**
  - Dedicated directory for Golang microservices or backend components.
  - Example `go.mod` for managing Go dependencies.
- **Environment Configuration:** Easily manage environment variables for different stages (dev, staging, prod).
- **Linting & Formatting:** (Optional - you can add configurations for ESLint, Prettier, Go fmt, etc.)
- **Dockerfile Examples:** (Optional - if you plan to containerize services)

---

## 🛠️ Prerequisites

Before you begin, ensure you have the following installed:

- **Node.js:** (Specify recommended version, e.g., v18.x or later)
- **Bun:** (Optional, if you intend to use Bun - specify version, e.g., v1.x or later)
- **Go:** (Specify recommended version, e.g., v1.20.x or later)
- **Git:** For version control.

---

## 🏁 Getting Started

1. **Use this template:**

   - Open firebase studio and use the blank template
   - Clone this repository:

     ```bash
     rm -rf ~/my-workspace
     git clone <your-new-repository-url>
     ```

## 🔧 Usage

### Running Locally

- **Firebase Emulators:** (Highly Recommended)

  ```bash
  firebase emulators:start
  ```

  This will start local emulators for Firebase services like Functions, Firestore, Auth, etc., allowing for rapid local development and testing.

- **Node.js Service (Standalone - if applicable):**

  - Navigate to your Node.js service directory.
  - Using Node:

    ```bash
    npm run dev # Or your defined development script
    ```

  - Using Bun:

    ```bash
    bun run dev # Or your defined development script
    ```

- **Golang Service (Standalone - if applicable):**

  - Navigate to your Golang service directory.
  - Run your Go application:

    ```bash
    go run main.go # Or your main Go file
    ```

### Deployment

- **Firebase Functions (Node.js):**

  ```bash
  firebase deploy --only functions
  ```

- **Firebase Hosting (if you have frontend assets):**

  ```bash
  firebase deploy --only hosting
  ```

- **Golang Services:**

  - Deployment for Golang services will depend on your chosen hosting solution (e.g., Cloud Run, Google Kubernetes Engine, App Engine).
  - Include instructions specific to your deployment strategy here. For example, if deploying to Cloud Run:

    ```bash
    # Example: Deploying a Go service to Google Cloud Run
    # gcloud run deploy <your-service-name> --source . --platform managed --region <your-region> --allow-unauthenticated
    ```

---
