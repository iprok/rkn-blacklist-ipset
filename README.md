# RKN blacklisting script using ipsec

## Installation

```bash
cp rkn-blacklist-ipset-update.sh /etc/cron.daily/
chmod 0755 /etc/cron.daily/rkn-blacklist-ipset-update.sh
/etc/cron.daily/rkn-blacklist-ipset-update.sh

iptables -A INPUT -m set --match-set blacklist-v4 src \
  -m limit --limit 6/min \
  -j LOG --log-prefix "[DROP RKN] " --log-level info
iptables -A INPUT -m set --match-set blacklist-v4 src -j DROP

ip6tables -A INPUT -m set --match-set blacklist-v6 src \
  -m limit --limit 6/min \
  -j LOG --log-prefix "[DROP RKN] " --log-level info
ip6tables -A INPUT -m set --match-set blacklist-v6 src -j DROP
```
