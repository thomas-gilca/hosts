#!/bin/bash

while read -r ip hostname rest; do
    [[ -z "$ip" || "$ip" == \#* ]] && continue

    if [[ "$ip" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then

        valid=true

        IFS='.' read -r o1 o2 o3 o4 <<< "$ip"

        for octet in "$o1" "$o2" "$o3" "$o4"; do
            if (( 10#$octet > 255 )); then
                valid=false
            fi
        done

        if $valid; then
            echo "$ip este valida"
        else
            echo "$ip este invalida"
        fi
    else
        echo "$ip este invalida"
    fi

done < /etc/hosts
