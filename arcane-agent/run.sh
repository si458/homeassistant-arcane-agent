#!/usr/bin/with-contenv bashio

ARCANE_MANAGER_API_URL="$(bashio::config 'manager_api_url')"
ARCANE_AGENT_TOKEN="$(bashio::config 'agent_token')"

# add date to default bashio log timestamp
declare __BASHIO_LOG_TIMESTAMP="%Y-%m-%d %T"

if [[ -z "${ARCANE_MANAGER_API_URL}" || -z "${ARCANE_AGENT_TOKEN}" ]]; then
    bashio::log.error "Set the Arcane Manager API URL and Agent Token in the app configuration."
    exit 1
fi

ARCANE_AGENT_TRANSPORT="$(bashio::config 'transport')"
ARCANE_ENVIRONMENT="$(bashio::config 'environment')"
[[ -z "${ARCANE_AGENT_TRANSPORT}" || "${ARCANE_AGENT_TRANSPORT}" == "null" ]] && ARCANE_AGENT_TRANSPORT=auto

export ARCANE_AGENT=true ARCANE_AGENT_TOKEN ARCANE_MANAGER_API_URL ARCANE_AGENT_TRANSPORT
[[ -n "${ARCANE_ENVIRONMENT}" && "${ARCANE_ENVIRONMENT}" != "null" ]] && export ARCANE_ENVIRONMENT

bashio::log.info "Starting Arcane Agent (transport: ${ARCANE_AGENT_TRANSPORT})"
mkdir -p /app/data
cd /app
exec /arcane-agent
