# NextStepMobileStockServiceAPI

Java 8 REST backend for MobileStock. The Flutter client uses the `/service/v1` API under the deployed application context.

Start with [AGENTS.md](AGENTS.md) and the [LLM Wiki](wiki/index.md).

- [API reference](wiki/api.md) and [architecture](wiki/architecture.md)
- [Pricing and sales](wiki/sales.md) and [inventory workflows](wiki/inventory.md)
- [Build, deployment and testing](wiki/operations.md)

Run `powershell -NoProfile -File tools/check-wiki.ps1` from the repository root to check documentation links and API mappings.
This check does not call the service. Some GET endpoints change document state; do not use them as health checks.
