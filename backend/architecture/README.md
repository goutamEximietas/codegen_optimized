# Backend Microservices Architecture

This directory contains architecture diagrams and documentation for the backend microservices:
- Order Ingestion Service
- Inventory Management Service
- Warehouse Orchestration Service

## Overview

The architecture is designed as a set of loosely coupled microservices communicating via REST APIs and Kafka messaging. Each service has its own database schema and responsibilities.

## Services

1. Order Ingestion Service (Java 17, Spring Boot 3)
2. Inventory Management Service (GoLang, Gin Framework)
3. Warehouse Orchestration Service (Python, FastAPI)

## Communication

- REST APIs for synchronous operations
- Kafka topics for asynchronous event-driven communication

## Next Steps

- Add detailed architecture diagrams
- Define API specifications
- Define authentication and authorization mechanisms
