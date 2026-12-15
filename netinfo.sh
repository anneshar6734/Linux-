#!/bin/bash 

if [[ -z $1 ]]; then
	echo "Usage: netinfo.sh example.com "
	exit 1
else  
	echo "==== DNS ====" 
	./dns.sh "$1"
	echo "==== HTTP ===="
	./http.sh "$1"
	echo "==== TLS ===="
	./tls.sh "$1"
	exit 0
fi
