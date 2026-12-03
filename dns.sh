#!/bin/bash

if [[ -n $@ ]]; then
	domain=$@
	result=$(dig +short "$domain" A)

	if [[ -z $result ]]; then 		
		echo "No A Record Found"
		exit 1
	else
        	echo "$result"	
	fi
else 
	echo "Usage: ./dns.sh domainName"
	exit 1
fi 	


