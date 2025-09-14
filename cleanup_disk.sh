#!/bin/bash
# cleanup_disk.sh -- Удаляет созданные мусорные файлы
TARGET_DIR="/var/lib/postgresql/16/main/filldisk_trash"
echo "Свободного места до очистки: "
df --output=avail / | tail -n 1
if [ -d "$TARGET_DIR" ]; then
echo "Удаление мусорных файлов из $TARGET_DIR..."
rm -rf "$TARGET_DIR"
echo "Очистка завершена."
else
echo "Папка $TARGET_DIR не найдена. Нечего удалять."
fi
echo "Свободного места после очистки: "
df --output=avail / | tail -n 1