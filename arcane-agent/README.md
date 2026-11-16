# Arcane Agent

This Home Assistant app runs the official Arcane Agent (v3). The agent makes an
outbound connection to the Arcane Manager, so no inbound port is needed. It
requires Supervisor and access to the host's Docker socket.

> **Protection mode must be disabled.** Open the app's **Info** tab, turn off
> **Protection mode**, then restart the app. Without this the app cannot access
> the host's Docker socket. Disabling it gives the app full control of Docker on
> the host, so only use it with a trusted Arcane Manager.

## Options

| Option | Required | Default | Description |
| --- | --- | --- | --- |
| `manager_api_url` | Yes | | Manager API URL from Arcane, for example `http://192.168.1.10:3552`. |
| `agent_token` | Yes | | The agent's API key, or an enrollment token (`arc_etkn_...`). |
| `transport` | No | `auto` | `auto`, `grpc` or `websocket`. |
| `environment` | No | `production` | Environment name passed to the agent. |

## Setup

1. In Arcane, open **Agents**, add an agent and copy the Manager API URL and
   the token.
2. Enter them in this app's configuration.
3. Start the app.

With an enrollment token, the agent registers on first start and stores the API
key it receives in `/app/data`.

## Upgrading from 2.x

Arcane v3 removed direct agents and polling. Edge and direct are replaced by a
single agent type, and the `mode` and `listen` options and port `3553` have been
removed from this app.

- **Former edge agents** are converted automatically and keep working.
- **Former direct agents** show up in Arcane as *Pending* with the same ID,
  keeping their webhooks, Git syncs, settings and jobs. To re-enroll: open
  **Agents**, select the agent, go to **Connection & Agent**, generate an
  enrollment token, paste it into `agent_token` here and restart the app.
- Remove any firewall rules or health checks for port `3553`.

See the [Arcane v3 migration guide](https://getarcane.app/docs/get-started/migrate-v3#agents)
for details.

## Data

Agent data is stored in the app's config folder, mapped to `/app/data`, and
should be included in Home Assistant backups.
