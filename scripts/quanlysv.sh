#!/bin/bash

FILE="data/sinhvien.txt"

if [ ! -f "$FILE" ]; then
    echo "Khong tim thay file du lieu sinh vien!"
    exit 1
fi

while true
do
    echo "======================================"
    echo " CHUONG TRINH QUAN LY SINH VIEN"
    echo "======================================"
    echo "1. Hien thi danh sach sinh vien"
    echo "2. Tim kiem sinh vien theo ma"
    echo "3. Thong ke sinh vien dat va khong dat"
    echo "4. Tinh diem trung binh"
    echo "5. Hien thi sinh vien co diem cao nhat"
    echo "6. Sap xep sinh vien theo diem giam dan"
    echo "0. Thoat chuong trinh"
    echo "======================================"

    read -p "Nhap lua chon: " choice

    case $choice in

        1)
            echo "===== DANH SACH SINH VIEN ====="
            cat "$FILE"
            ;;

        2)
            read -p "Nhap ma sinh vien can tim: " masv
            result=$(grep "^$masv," "$FILE")

            if [ -n "$result" ]; then
                echo "Thong tin sinh vien:"
                echo "$result"
            else
                echo "Khong tim thay sinh vien!"
            fi
            ;;

        3)
            dat=$(awk -F',' '$3 >= 5 {count++} END {print count+0}' "$FILE")
            khongdat=$(awk -F',' '$3 < 5 {count++} END {print count+0}')

            echo "So sinh vien dat: $dat"
            echo "So sinh vien khong dat: $khongdat"
            ;;

        4)
            echo "Diem trung binh:"
            awk -F',' '{sum += $3; count++} END {if(count>0) printf "%.2f\n", sum/count}' "$FILE"
            ;;

        5)
            echo "===== SINH VIEN CO DIEM CAO NHAT ====="
            sort -t',' -k3,3nr "$FILE" | head -n 1
            ;;

        6)
            echo "===== DANH SACH DIEM GIAM DAN ====="
            sort -t',' -k3,3nr "$FILE"
            ;;

        0)
            echo "Thoat chuong trinh!"
            break
            ;;

        *)
            echo "Lua chon khong hop le! Vui long nhap lai."
            ;;

    esac

    echo
done
