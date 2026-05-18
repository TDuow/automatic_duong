#!/bin/bash

PROJECT_DIR=~/automation_project
DATA_DIR=$PROJECT_DIR/data
BACKUP_DIR=$PROJECT_DIR/backups
LOG_DIR=$PROJECT_DIR/logs
LOG_FILE=$LOG_DIR/backup.log

TIME=$(date +"%Y-%m-%d_%H-%M")

BACKUP_FILE=data_backup_$TIME.tar.gz

echo "===== BAT DAU BACKUP ====="

if [ ! -d "$BACKUP_DIR" ]; then
    mkdir -p "$BACKUP_DIR"
    echo "Da tao thu muc backups/"
else
    echo "Thu muc backups da ton tai"
fi

tar -czf $BACKUP_DIR/$BACKUP_FILE $DATA_DIR

if [ $? -eq 0 ]; then
    STATUS="Thanh cong"
else
    STATUS="That bai"
fi

echo "[$(date)] Backup File: $BACKUP_FILE | Trang thai: $STATUS" >> $LOG_FILE

ping -c 1 google.com > /dev/null 2>&1

if [ $? -eq 0 ]; then
    INTERNET_STATUS="Co ket noi Internet"
else
    INTERNET_STATUS="Khong co ket noi Internet"
fi

echo "[$(date)] Internet: $INTERNET_STATUS" >> $LOG_FILE

echo "===== KET THUC BACKUP ====="
