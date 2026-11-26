#!/bin/bash

echo "===== KIEM TRA HE THONG ====="

echo "Ten nguoi dung: $(whoami)"
echo "Ten may tinh: $(hostname)"
echo "Ngay gio hien tai: $(date)"
echo "Phien ban Linux Kernel: $(uname -r)"

echo "===== RAM ====="
free -h

echo "===== DUNG LUONG O DIA ====="
df -h

echo "===== KIEM TRA MANG ====="

if ping -c 2 google.com.vn > /dev/null 2>&1
then
    echo "Co ket noi mang"
else
    echo "Khong xac nhan duoc ket noi mang"
fi

echo "===== KET THUC ====="
