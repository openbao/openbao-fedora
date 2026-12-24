#!/bin/sh
# Check that if the default configuration is in use and the old file
# storage has not been migrated to raft storage that an error is shown
# telling how to migrate.  Otherwise a new empty raft database would be
# silently created.

if [ ! -d /var/lib/openbao/data/core ]; then
    # No file storage
    exit
fi

if [ -f /var/lib/openbao/raft/raft.db ]; then
    # raft storage already there
    exit
fi
STORAGECONFIG="$(grep ^storage /etc/openbao.d/*.hcl)"
if [ "$STORAGECONFIG" != 'storage "raft" {' ]; then
    # The storage block was redefined
    exit
fi

echo 'storage type has changed to "raft".  Do `runuser -u openbao -- bao operator migrate -config /usr/share/openbao/filemigrateraft.hcl`.' >&2
# 255 is recognized by RestartPreventExitStatus to cause immediate fail stop
exit 255
