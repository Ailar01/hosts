#!/bin/bash

cat /etc/hosts | while read ip name rest; do
    if [ -z "$ip" ] || [[ "$ip" == \#* ]] || [[ "$ip" == *:* ]] || [ "$name" = "localhost" ]; then
        continue
    fi

    real_ips=$(nslookup "$name" 8.8.8.8 2>/dev/null | awk '/^Address: / { print $2 }')

    if [ -n "$real_ips" ]; then
        if ! echo "$real_ips" | grep -qw "$ip"; then
            echo "Bogus IP for $name in /etc/hosts!"
        fi
    fi
done
