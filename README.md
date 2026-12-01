# Payments Backend in Go

A production-grade payments backend built with Go and a microservices architecture.

This project demonstrates how to design, build, and run a scalable payments system using modern backend engineering practices, including double-entry accounting, distributed transactions, idempotency, event-driven communication, authentication, and observability.

## Overview

The system consists of six independent Go microservices communicating through HTTP, gRPC, and NATS JetStream.

Each service has its own PostgreSQL database and is responsible for a specific domain within the payments platform.

## Architecture

### Services

| Service | Port | Description |
| --- | --- | --- |
| Gateway | 8080 | Public entry point, JWT authentication, rate limiting, and request routing |
| Wallet | 8081, gRPC 9081 | Double-entry ledger, wallet balances, deposits, transfers, and FX |
| Auth | 8082 | User authentication, password hashing, access tokens, and refresh tokens |
| Transfer | 8083 | Transfer orchestration using sagas, retries, and compensation |
| Notification | 8084 | Event-driven email notifications and message handling |
| Webhook | 8085 | Signed webhook deliveries, retries, and delivery tracking |

### Infrastructure

The project uses Docker Compose to run the supporting infrastructure:

- PostgreSQL 17
- Redis
- NATS JetStream
- Mailpit
- Jaeger
- Prometheus
- Grafana

## Features

- **Double-Entry Ledger:** Financial transactions are recorded using double-entry accounting principles.
- **Wallet Management:** Create wallets, manage balances, deposit funds, and transfer money.
- **Idempotency:** Prevent duplicate financial operations using idempotency keys.
- **Authentication:** Secure authentication using Argon2id password hashing, EdDSA access tokens, and rotating refresh tokens.
- **Microservices Communication:** HTTP, gRPC, and NATS JetStream.
- **Event-Driven Architecture:** Transactional outbox pattern and reliable event processing.
- **Distributed Transactions:** Saga orchestration with retries and compensation.
- **Notifications:** Idempotent event consumers, retry mechanisms, and dead-letter queues.
- **Webhooks:** Signed webhook deliveries with retry and replay capabilities.
- **Multi-Currency Support:** Currency conversion, FX quotes, and transaction fees.
- **Fraud Detection:** Velocity limits, configurable rules, and manual review.
- **Observability:** Distributed tracing, metrics, and Grafana dashboards.
- **Testing:** Unit tests, integration tests, race detection, fuzz testing, and load testing.
- **Containerization:** Docker images and Docker Compose deployment.
- **Kubernetes:** Helm-based deployment and autoscaling.

## Financial Design Principles

The system follows important financial consistency rules:

1. Money is represented as `int64` in minor currency units, never floating-point numbers.
2. Account balances are derived from ledger entries.
3. Every transaction's ledger entries must sum to zero per currency.
4. Financial write operations must be idempotent.
5. Events are published through a transactional outbox.
6. Transfers must preserve ledger consistency, even when failures occur.

## Technology Stack

| Category | Technologies |
| --- | --- |
| Language | Go |
| Database | PostgreSQL 17 |
| Cache | Redis |
| Messaging | NATS JetStream |
| API Communication | HTTP, gRPC |
| Authentication | JWT, EdDSA, Argon2id |
| Database Tools | sqlc, pgx |
| Observability | OpenTelemetry, Prometheus, Grafana, Jaeger |
| Infrastructure | Docker, Docker Compose |
| Orchestration | Kubernetes, Helm |
| Testing | Go Testing, Testcontainers, k6 |

## Getting Started

### Prerequisites

Make sure you have the following installed:

- Go 1.26
- Docker
- Docker Compose
- Make

The following tools are only required when creating migrations or regenerating code:

- golang-migrate
- sqlc
- buf

### 1\. Clone the repository

bash

```bash
git clone https://github.com/musa347/payments.git
cd payments
```

### 2\. Generate development signing keys

bash

```bash
make keys
```

This generates temporary signing keys for local development in the `secrets/` directory.

### 3\. Start the application

bash

```bash
docker compose --profile app up -d --build --wait
```

This starts the infrastructure, runs migrations, and launches all six services.

### 4\. Test the API

Open the `.http` files inside the `api/` directory using the VS Code REST Client extension.

Start with:

text

```text
api/gateway.http
```

Use the requests to interact with the API.

## Development

To run individual services locally, first start the infrastructure:

bash

```bash
docker compose up -d
```

Then run the service you want to work on:

bash

```bash
make run-wallet
```

Other available commands:

bash

```bash
make run-auth
make run-transfer
make run-notification
make run-gateway
make run-webhook
```

## Monitoring and Observability

Once the application is running, the following tools are available:

| Tool | URL | Purpose |
| --- | --- | --- |
| Mailpit | [http://localhost:8025](<http://localhost:8025>) | View outgoing emails |
| Jaeger | [http://localhost:16686](<http://localhost:16686>) | Distributed tracing |
| Prometheus | [http://localhost:9090](<http://localhost:9090>) | Metrics collection |
| Grafana | [http://localhost:3000](<http://localhost:3000>) | Metrics visualization and dashboards |

## Testing

Run the available test commands:

### Unit Tests

bash

```bash
make test
```

Runs unit tests without requiring external infrastructure.

### Integration Tests

bash

```bash
make test-integration
```

Runs integration tests against PostgreSQL, Redis, and NATS using temporary containers. Docker is required.

### Race Detection

bash

```bash
make test-race
```

Runs tests with Go's race detector.

### Load Testing

bash

```bash
make loadtest
```

Runs a k6 load test against transfers through the API gateway. The application must already be running.

## Project Structure

The project is organized around independent services and shared infrastructure.

text

```text
payments/
├── api/                 # HTTP API request examples
├── cmd/                 # Service entry points
├── internal/            # Application and domain logic
├── migrations/          # Database migrations
├── secrets/             # Local development signing keys
├── docker-compose.yml   # Local infrastructure and services
├── Makefile             # Development commands
└── README.md
```

_Note: The directory structure above is a high-level illustration. Individual directories may differ depending on the implementation._

## Contributing

Contributions, suggestions, and bug reports are welcome.

To contribute:

1. Fork the repository.
2. Create a feature branch.
3. Make your changes.
4. Run the relevant tests.
5. Commit your changes.
6. Open a Pull Request.

## License

This project is licensed under the MIT License.

See the LICENSE file for details.

## Disclaimer

This project is intended for educational and development purposes. It demonstrates financial backend architecture and engineering practices but should not be considered a production-ready financial system without additional security audits, compliance reviews, and operational safeguards.

One important note: I updated the clone URL to `musa347/payments` to match your GitHub username. Make sure the repository exists under that account before sharing the README.
