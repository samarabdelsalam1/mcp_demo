# MCP Demo Rails App

This project is a small Ruby on Rails application that exposes a Model Context Protocol (MCP) server over HTTP. It includes example tools for working with a simple SQLite-backed user database.

## What this app does

The application provides two MCP tools:

- List users: returns all registered users
- Get user info: returns the name and email for a specific user ID

The MCP endpoint is exposed at `/mcp`.

## Requirements

To run the app, you need:

- Docker and Docker Compose
- Optional: Ruby, Bundler, and SQLite development libraries if you want to run it outside Docker

## Docker setup (recommended)

1. Build and start the app:
   ```bash
   docker compose up --build
   ```

2. The app will be available at:
   - Health check: http://localhost:3000/up
   - MCP endpoint: http://localhost:3000/mcp

3. To stop the app:
   ```bash
   docker compose down
   ```

## Local setup

If you want to run the app directly on your machine instead of using Docker:

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Set up the database:
   ```bash
   bin/rails db:prepare
   ```

3. Start the Rails server:
   ```bash
   bin/rails server
   ```

4. Open the app:
   - Health check: http://localhost:3000/up
   - MCP endpoint: http://localhost:3000/mcp

## Project structure highlights

- `app/mcp_tools/` contains the MCP tool implementations
- `config/routes.rb` mounts the MCP endpoint
- `db/` contains the SQLite database schema and migrations
- `bin/mcp_server` provides a simple stdio-based MCP server script

## Example MCP tools

- `ListUsersTool`: returns all users as JSON
- `GetUserInfoTool`: accepts an `id` argument and returns that user's details

