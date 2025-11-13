#!/bin/sh

source /etc/tailscale/tailscale.conf

/bin/tailservice --name $tailscale_hostname --tcp 222:222 --data-dir /etc/tailscale &
