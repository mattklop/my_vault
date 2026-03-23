#!/bin/bash

# Скрипт для извлечения субтитров с YouTube-видео
# Требует установленных Python 3, yt-dlp и webvtt-py
# Использование: ./youtube_transcript_extractor.sh <YOUTUBE_URL> <OUTPUT_FILE>

URL=$1
OUTPUT_FILE=$2

if [ -z "$URL" ] || [ -z "$OUTPUT_FILE" ]; then
    echo "Использование: $0 <YOUTUBE_URL> <OUTPUT_FILE>"
    exit 1
fi

echo "Настройка виртуального окружения Python..."
VENV_DIR="/tmp/yt_extractor_venv"
python3 -m venv "$VENV_DIR"
source "$VENV_DIR/bin/activate"

echo "Установка зависимостей..."
pip install yt-dlp webvtt-py > /dev/null 2>&1

VTT_FILE="/tmp/temp_transcript.vtt"

echo "Скачивание субтитров с помощью yt-dlp..."
# Скачиваем авто-субтитры в формате vtt (английский по умолчанию)
yt-dlp --write-auto-subs --skip-download --sub-format vtt -o "/tmp/temp_transcript" "$URL"

# yt-dlp добавляет язык в название файла, находим его
DOWNLOADED_VTT=$(ls /tmp/temp_transcript.*.vtt 2>/dev/null | head -n 1)

if [ -z "$DOWNLOADED_VTT" ]; then
    echo "Ошибка: Не удалось скачать субтитры."
    deactivate
    exit 1
fi

echo "Очистка субтитров от технического мусора..."
python3 -c "
import webvtt
import re
import sys

vtt_file = '$DOWNLOADED_VTT'
out_file = '$OUTPUT_FILE'

seen_lines = []
output = []

try:
    for caption in webvtt.read(vtt_file):
        text = re.sub(r'<[^>]+>', '', caption.text).strip()
        lines = text.split('\n')
        time_start = caption.start.split('.')[0]
        
        for line in lines:
            line = line.strip()
            if line and (not seen_lines or line != seen_lines[-1]):
                seen_lines.append(line)
                if len(seen_lines) % 15 == 1:
                    output.append(f'\n[{time_start}] ')
                output.append(line + ' ')
                
    with open(out_file, 'w') as f:
        f.write(''.join(output))
    print(f'Готово! Чистый текст сохранен в {out_file}')
except Exception as e:
    print('Ошибка при обработке VTT:', e)
    sys.exit(1)
"

# Очистка
rm "$DOWNLOADED_VTT"
deactivate

echo "Работа завершена."
