#!/usr/bin/with-contenv bashio

# The repo lives in /data so it survives add-on restarts and updates, and every
# installation gets its own peer identity on first start.
export IPFS_PATH=/data/ipfs
export GOMEMLIMIT=400MiB

if [ ! -f "$IPFS_PATH/config" ]; then
  bashio::log.info "Creating the IPFS repo in $IPFS_PATH"
  ipfs init -p local-discovery
  ipfs bootstrap add /dns4/1.pubsub.aira.life/tcp/443/wss/ipfs/QmdfQmbmXt6sqjZyowxPUsmvBsgSGQjm4VXrV7WGy62dv8
  ipfs bootstrap add /dns4/2.pubsub.aira.life/tcp/443/wss/ipfs/QmPTFt7GJ2MfDuVYwJJTULr6EnsQtGVp8ahYn9NSyoxmd9
  ipfs bootstrap add /dns4/3.pubsub.aira.life/tcp/443/wss/ipfs/QmWZSKTEQQ985mnNzMqhGCrwQ1aTA6sxVsorsycQz9cQrw
fi

ipfs config Datastore.StorageMax 1GB
ipfs config --json Datastore.StorageGCWatermark 70
ipfs config Addresses.Gateway /ip4/0.0.0.0/tcp/8180
ipfs config Routing.Type autoclient
ipfs config --json Swarm.ConnMgr '{"Type":"basic","LowWater":20,"HighWater":60,"GracePeriod":"30s"}'
ipfs config Swarm.ResourceMgr.MaxMemory 256MB

bashio::log.info "Starting the IPFS daemon"
exec /usr/bin/ipfs daemon --enable-gc --migrate=true
