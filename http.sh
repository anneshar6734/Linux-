#!/bin/bash

if [[ -z $1 ]]; then 
	echo "Usage: http.sh url"
	exit 1

else
	curl -sI https://"$1" | grep -Ei '^(server|http)'
    exit 0
fi
