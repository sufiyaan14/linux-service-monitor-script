#!/bin/bash

SERVICES=("nginx" "mysql")

echo "==== Service Monitor ===="
echo ""

for SERVICE in "${SERVICES[@]}"
do
	if systemctl is-active --quiet $SERVICE
	then
	    echo "$SERVICE is running"
	else
	    echo "$SERVICE is NOT running"
	    echo "Restarting $SERVICE..."

	    sudo systemctl start $SERVICE

	    if systemctl is-active --quiet $SERVICE
	    then
		echo "$SERVICE restarted successfully"
	    else
		echo "Failed to restart $SERVICE"
	    fi
	fi

	echo ""
done 
