# OpenTelemetry Instrumentation Guide

## Overview
This guide explains how to instrument the Task Management Application services using OpenTelemetry SDKs.

## Steps
1. Add OpenTelemetry SDK dependencies to your service.
2. Initialize tracer provider with OTLP exporter pointing to the OpenTelemetry Collector.
3. Instrument HTTP handlers, database calls, and messaging clients.
4. Export traces to the collector.
5. Verify traces in Jaeger UI.

## Example (Node.js)
```javascript
const { NodeTracerProvider } = require('@opentelemetry/sdk-trace-node');
const { registerInstrumentations } = require('@opentelemetry/instrumentation');
const { JaegerExporter } = require('@opentelemetry/exporter-jaeger');
const { SimpleSpanProcessor } = require('@opentelemetry/sdk-trace-base');

const provider = new NodeTracerProvider();
const exporter = new JaegerExporter({
  endpoint: 'http://otel-collector.taskapp.svc.cluster.local:14268/api/traces'
});
provider.addSpanProcessor(new SimpleSpanProcessor(exporter));
provider.register();

// Instrumentations
registerInstrumentations({
  tracerProvider: provider,
  instrumentations: [
    // Add instrumentations here
  ],
});
```
