#!/bin/bash 

read -p "Enter the CIDR: " cidr

prefix="${cidr##*/}" 
# things after hash will be deleted. "*" means all until "/"
echo Prefix: "$prefix"

total_hosts_power=$((32-"$prefix")) 
echo Total Hosts: "$((2**$total_hosts_power-2))"

