# Monitoring Stack

A complete monitoring solution for PostgreSQL using Docker Compose, Prometheus, and Grafana.

## Overview

This stack provides real-time visibility into PostgreSQL database performance using the PostgreSQL Exporter, Prometheus for metrics storage, and Grafana for visualization.

## Components

| Component | Purpose | Port |
|-----------|---------|------|
| PostgreSQL 15 | Database to monitor | 5432 |
| PostgreSQL Exporter | Metrics collector | 9187 |
| Prometheus | Time-series database | 9090 |
| Grafana | Dashboard visualization | 3000 |

## Prerequisites

- Docker Engine 20.10+
- Docker Compose 2.0+

## Quick Start

Clone the repository and start the stack:

```bash
git clone <repository-url>
cd monitoring-stack
docker-compose up -d
```

Wait about 30 seconds for all containers to become healthy.

## Configuration

Default credentials (change in `docker-compose.yml` for production):

| Service | Username | Password |
|---------|----------|----------|
| PostgreSQL | admin | admin123 |
| Grafana | admin | admin123 |

### Prometheus Configuration

The file `prometheus/prometheus.yml` defines the scrape target for the PostgreSQL Exporter.

### Grafana Provisioning

Grafana is automatically provisioned with a Prometheus data source and a pre-built dashboard.

## Database Initialization

On first start, the PostgreSQL container automatically creates a sample table with test data. No manual SQL is required.

## Accessing the Interfaces

| Service | URL | Credentials |
|---------|-----|--------------|
| Grafana | http://localhost:3000 | admin / admin123 |
| Prometheus | http://localhost:9090 | (no auth) |
| PostgreSQL Exporter Metrics | http://localhost:9187/metrics | (no auth) |

### Importing the Dashboard Manually (if not auto-provisioned)

1. Log into Grafana (admin/admin123)
2. Go to Dashboards → Browse → Import
3. Upload the JSON file from `grafana/provisioning/dashboards/postgres-dashboard.json`
4. Select the `Prometheus` data source
5. Click Import

## Dashboard Overview

The dashboard includes the following panels:

- Database Size
- Live vs Dead Tuples
- Table Operations (inserts/updates/deletes per second)
- Sequential vs Index Scans
- AutoVacuum Activity

![The Working Graph](image.png)
## Troubleshooting

### Container fails to start

Ensure the file `postgres/init.sql` exists and is a regular file (not a directory). If you see an "Is a directory" error, remove it and recreate the stack.

### No metrics appear in Grafana

Verify the exporter is running:

```bash
curl http://localhost:9187/metrics | head -20
```

If metrics are present, check that the time range in Grafana is set to "Last 15 minutes" or wider.

### Prometheus cannot scrape the exporter

Check network connectivity:

```bash
docker exec -it monitoring-prometheus wget -O- http://postgres-exporter:9187/metrics
```

If it fails, restart the stack: `docker-compose restart`

## Project Structure

```
monitoring-stack/
├── docker-compose.yml
├── postgres/
│   └── init.sql
├── prometheus/
│   └── prometheus.yml
├── grafana/
│   └── provisioning/
│       ├── datasources/
│       └── dashboards/
└── README.md
```

## Cleanup

To stop and remove all containers and volumes:

```bash
docker-compose down -v
```

To keep data (preserve volumes):

```bash
docker-compose down
```

