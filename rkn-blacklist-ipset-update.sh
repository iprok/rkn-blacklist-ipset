#!/bin/bash
curl -s https://raw.githubusercontent.com/C24Be/AS_Network_List/refs/heads/main/blacklists_iptables/blacklist.ipset -o /tmp/blacklist.ipset

ipset create blacklist-v4 hash:net family inet hashsize 4096 maxelem 16384 2>/dev/null
ipset create blacklist-v6 hash:net family inet6 hashsize 1024 maxelem 4096 2>/dev/null

ipset flush blacklist-v4
ipset flush blacklist-v6

grep -v create /tmp/blacklist.ipset | ipset restore

rm -f /tmp/blacklist.ipset
