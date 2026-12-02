#!/bin/bash

verify_ip() {
    local host="$1"
    local ip="$2"
    local dns_server="$3"

    local real_ips
    real_ips=$(nslookup "$host" "$dns_server" 2>/dev/null | awk '/^Address: / { print $2 }')

    if [ -n "$real_ips" ]; then
        if ! echo "$real_ips" | grep -qw "$ip"; then
            echo "Bogus IP ($ip) for $host using DNS $dns_server!"
            return 1
        fi
    fi
    return 0
}

DNS="8.8.8.8"

cat /etc/hosts | while read ip name rest; do
    if [ -z "$ip" ] || [[ "$ip" == \#* ]] || [[ "$ip" == *:* ]] || [ "$name" = "localhost" ]; then
        continue
    fi

    verify_ip "$name" "$ip" "$DNS"
done
echo "Modificat de Aylaraaaa21"
