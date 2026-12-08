#!/bin/bash

if [[ -z $1 ]]; then 
	echo "Usage: http.sh url"
	exit 1

else
	result=$(curl -s -o /dev/null -w "%{http_code}\n"  https://"$1") 
	echo status code: "$result"
	curl -sI https://"$1" | grep -i server 
       	exit 0
fi
