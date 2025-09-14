#!/bin/bash
# fill_disk.sh -- Заполняет свободное место мусорными файлами
TARGET_DIR="/var/lib/postgresql/16/main/filldisk_trash"
BLOCK_SIZE_MB=100
mkdir -p "$TARGET_DIR"
cd "$TARGET_DIR" || exit 1
echo "Свободного места до заполнения: "
df --output=avail / | tail -n 1
echo "Заполнение диска мусорными файлами в $TARGET_DIR..."
i=0
while :; do
dd if=/dev/urandom of="trash_$i.bin" bs=1M count=$BLOCK_SIZE_MB
status=none || break
((i++))
# Проверим, есть ли ещё свободное место
FREE_SPACE=$(df --output=avail "$TARGET_DIR" | tail -n 1)
if (( FREE_SPACE < BLOCK_SIZE_MB )); then
echo "Свободное место закончилось."
break
fi
done
echo "Создано $i файлов, каждый по $BLOCK_SIZE_MB MB."
echo "Свободного места после заполнения: "
df --output=avail / | tail -n 1