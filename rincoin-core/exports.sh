# What other apps on the Umbrel use to reach this node
export APP_RINCOIN_NODE_HOST="rincoin-core_node_1"
export APP_RINCOIN_DATA_DIR="${EXPORTS_APP_DATA_DIR}/rincoin"
export APP_RINCOIN_NETWORK="main"

# Rincoin's own ports. Forward the P2P port for inbound connections; RPC stays on the Umbrel
# network.
export APP_RINCOIN_P2P_PORT="9555"
export APP_RINCOIN_RPC_PORT="9556"

export APP_RINCOIN_RPC_USER="umbrel"
# From this app's own id, not ${app_entropy_identifier}: umbreld sources this file for each app
# that depends on this one, and there app_entropy_identifier names that app.
export APP_RINCOIN_RPC_PASS="$(derive_entropy "app-${EXPORTS_APP_ID}-seed-rpc-password")"
