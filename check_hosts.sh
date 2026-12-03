#!/bin/bash

check_host_ip() {
    hostname="$1"
    ip="$2"
    dns_server="$3"

    if [[ ! "$ip" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
        echo "$hostname: IP invalid"
        return 1
    fi

    IFS='.' read -r o1 o2 o3 o4 <<< "$ip"

    for octet in "$o1" "$o2" "$o3" "$o4"; do
        if (( 10#$octet > 255 )); then
            echo "$hostname: IP invalid"
            return 1
        fi
    done

    result=$(dig +short @"$dns_server" "$hostname" A)

    if [[ "$result" == "$ip" ]]; then
        echo "$hostname: asociere valida"
        return 0
    else
        echo "$hostname: asociere invalida"
        echo "DNS returnat: $result"
        return 1
    fi
}

while read -r ip hostname rest; do
    [[ -z "$ip" || "$ip" == \#* ]] && continue

    check_host_ip "$hostname" "$ip" "8.8.8.8"

done < /etc/hosts
