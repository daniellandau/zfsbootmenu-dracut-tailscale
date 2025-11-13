#!/bin/bash

check() {
  return 0
}

depends() {
  echo crypt-ssh
  return 0
}

install() {
  dinfo "TAILSCALE"
  echo "tailscale_hostname=$tailscale_hostname" >/tmp/tailscale.conf
  inst /tmp/tailscale.conf /etc/tailscale/tailscale.conf
  inst_hook pre-udev 991 "$moddir/tailscale-start.sh"
  inst_hook pre-pivot 05 "$moddir/tailscale-stop.sh"
  inst /build/tailscale/tailscaled.state /etc/tailscale/tailscaled.state
  inst "$moddir/tailservice" /bin/tailservice
}
