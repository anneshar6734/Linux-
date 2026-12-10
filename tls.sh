#!/bin/bash

if [[ -z $1 ]]; then
	echo "Usage: tls.sh example.com"
	exit 1 	     
else
	openssl s_client -connect "$1":443 -servername "$1" </dev/null 2>/dev/null | openssl x509 -noout -enddate
	exit 0
fi 

