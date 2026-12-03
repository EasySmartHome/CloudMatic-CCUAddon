# Third-party components

The add-on ships these prebuilt third-party binaries. They keep their own licenses; the BSD 3-Clause license in `LICENSE` covers only the CloudMatic code in this repository.

| File | Component | License | Source |
|---|---|---|---|
| `tun.ko` | Linux kernel TUN/TAP module (kernel 2.6.21.3, ARM, for the CCU2) | GPL-2.0-only | https://www.kernel.org/pub/linux/kernel/v2.6/ (`drivers/net/tun.c`) |
| `user/zabbix_agentd`, `user/zabbix_agentd.i686` | Zabbix agent | GPL-2.0-or-later | https://www.zabbix.com/download_sources |
| `user/nginx.*`, `user/nginx` | nginx (1.25.2; `nginx.ccu3` is 1.2.8) | BSD-2-Clause | https://nginx.org/en/download.html |

The binaries are unmodified builds of the upstream sources. If you need the exact source for a GPL component shipped here, open an issue in this repository and we will provide it.
