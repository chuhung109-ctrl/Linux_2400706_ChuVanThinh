#!/bin/bash

DATA="data"
BACKUP="backup"
LOG="logs/backup.log"

echo "===== CHUONG TRINH SAO LUU ====="
echo "Bat dau qua trinh sao luu du lieu..."
if [ ! -d "$DATA" ]; then
    echo "Thu muc data khong ton tai!"
    echo "$(date) | SAO LUU THAT BAI" >> "$LOG"
    exit 1
fi

filename="backup_$(date +%Y%m%d_%H%M%S).tar.gz"

tar -czf "$BACKUP/$filename" "$DATA"

if [ $? -eq 0 ]; then
    echo "Sao luu thanh cong!"
    echo "Ten file: $filename"
    echo "$(date) | $filename | THANH CONG" >> "$LOG"
else
    echo "Sao luu that bai!"
    echo "$(date) | $filename | THAT BAI" >> "$LOG"
fi

echo "===== DANH SACH FILE SAO LUU ====="
ls -lh "$BACKUP"
