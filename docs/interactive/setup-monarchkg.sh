#!/bin/bash

./../../etc/network/etc-hosts.sh local.monarchkg.monarch

if ! rclone --version &> /dev/null
then
    echo "Error: rclone could not be found."
    usage
    exit 1
fi

TARGET_S3_REMOTE="cgdslts"
LOCAL_MONARCH_NEO4J_DIRECTORY=".monarchkg-neo4j"
LOCAL_DUMP_PATH="$LOCAL_MONARCH_NEO4J_DIRECTORY/dump"

if ! rclone listremotes | grep -q "$TARGET_S3_REMOTE"
then
  echo "Missing expected '$TARGET_S3_REMOTE' rclone remote; aborting operation"
  usage
  exit 1
fi

if ! rclone lsf "$TARGET_S3_REMOTE:" | grep -q rosalution
then
  echo "Missing expected root path 'rosalution/' in bucket"
  exit 1
fi

mkdir -p "$LOCAL_DUMP_PATH"

neo4j_dirs=('logs' 'conf' 'data' 'plugins')

for dir in "${neo4j_dirs[@]}"; do
  mkdir -p "$LOCAL_MONARCH_NEO4J_DIRECTORY/$dir"
done

backup_absolute_path="$TARGET_S3_REMOTE:cgds-public/monarchkg-neo4j/monarch-kg-2026-12-15.neo4j.dump"
local_destination_filepath="$LOCAL_DUMP_PATH/neo4j.dump"

if [ -f "$local_destination_filepath" ]; then
    echo "MonarchKG neo4j dump '$local_destination_filepath' already exists."
    read -rp "Do you want to (o)verwrite, (b)ackup and use new, or (c)ancel? [o/b/c]: " choice
    
    case "$choice" in
        o|O )
            echo "Overwriting $local_destination_filepath..."
            ;;
        b|B )
            base_filename=$(basename ${local_destination_filepath})
            date_stamp=$(date +"%Y-%m-%d-%s")
            backup_dump_filename="${base_filename}.archive.bak.$date_stamp"
            archived_filepath_dumps="$LOCAL_MONARCH_NEO4J_DIRECTORY/archived-dumps"
            mkdir -p "$archived_filepath_dumps"
            mv "$local_destination_filepath" "$archived_filepath_dumps/$backup_dump_filename"
            echo "Backed up to $archived_filepath_dumps/$backup_dump_filename..."
            ;;
        c|C|* )
            echo "Operation complete."
            exit 0
            ;;
    esac
fi

rclone copyto -P  "$backup_absolute_path" "$local_destination_filepath" --ignore-times
echo "Setup MonarchKG neo4j local provision complete. Ready to startup with docker compose"
