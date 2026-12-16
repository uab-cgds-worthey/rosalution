#!/bin/bash
# shellcheck source=/dev/null

if [ -d /data/databases/neo4j ] && neo4j-admin "$@"
then
    echo "MonarchKG Neo4j database migration complete"
else
    echo "MonarchKG Neo4j database migration failed"
fi