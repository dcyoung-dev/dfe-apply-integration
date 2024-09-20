# Developing with DevContainers

## Prerequisites

- [Docker](https://www.docker.com/)
- [VSCode](https://code.visualstudio.com/) (optional)

## Getting Started

1. Clone the repository
2. Open the repository in VSCode
3. Follow prompts to open the repository as a [devcontainer](https://code.visualstudio.com/docs/remote/containers)
4. visit `http://localhost:5000` to view application
5. visit `http://localhost:5050` to access pgadmin - databse viewer

# Developing

## Prerequisites

- [Ruby v3.3.5](https://www.ruby-lang.org/en/)
- [NodeJS v22.9.0](https://nodejs.org/en/)
- [PostgreSQL v16](https://www.postgresql.org/)
- [asdf](https://asdf-vm.com/) (optional)
  - `.tool-versions` file included for asdf

## Getting Started

1. Clone the repository
2. Setup repository
   ```sh
   bin/setup
   ```
3. Start the development server
   ```sh
   bin/dev
   ```
4. visit `http://localhost:5000` to view application
