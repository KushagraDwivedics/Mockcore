#!/bin/bash

LOG_FILE="/var/log/mock-service.log"

while true; do
	echo "$(date) - Mock service is running..." >> $LOG_FILE
	sleep 10
done
