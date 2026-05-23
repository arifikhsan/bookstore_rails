# OpenTelemetry Setup for Rails

This Rails app is configured with OpenTelemetry for centralized observability.

## Features

- **Jaeger**: Distributed tracing visualization
- **Prometheus**: Metrics collection (optional, for system metrics)
- **Grafana**: Dashboard and visualization

## Quick Start

### 1. Install Gems

```bash
bundle install
```

### 2. Start Backend Services

```bash
docker-compose up -d
```

This starts:
- **Jaeger UI**: http://localhost:16686
- **Prometheus**: http://localhost:9090
- **Grafana**: http://localhost:3000 (admin/admin)

### 3. Start Rails

```bash
rails s
```

### 4. View Traces

Visit http://localhost:16686 and select `bookstore-rails` from the service dropdown to see traces.

## Configuration

Environment variables (see `.env.example`):

- `OTEL_SERVICE_NAME`: Service name (default: bookstore-rails)
- `OTEL_SERVICE_VERSION`: Service version
- `OTEL_EXPORTER_JAEGER_ENDPOINT`: Jaeger collector endpoint

Copy `.env.example` to `.env` and customize as needed.

## Multi-App Setup

For multiple Rails apps:

1. Create a new Rails app
2. Copy this setup (Gemfile entries, config/initializers/opentelemetry.rb, docker-compose.yml)
3. Change `OTEL_SERVICE_NAME` in `.env` for each app
4. Point all apps to the same Jaeger endpoint

All apps will send telemetry to the same Jaeger backend for centralized visibility.

## Production Notes

- Replace `OTEL_EXPORTER_JAEGER_ENDPOINT` with your managed Jaeger endpoint
- Adjust batch processor settings for your volume
- Jaeger has built-in UI for trace visualization

## Instrumented Components

- Rails framework (requests, routing)
- PostgreSQL queries
- HTTP requests
- Active Job background jobs
- Active Record
- Action View

