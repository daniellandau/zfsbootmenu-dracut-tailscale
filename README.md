# Tailscale access to ZFSBootMenu with dracut

```
mkdir dropbear tailscale
cp ~/.ssh/authorized_keys dropbear/root_key
sudo chown root:root dropbear/root_key  # upstream module in github has this fixed, but Void Linux doesn't
for keytype in rsa ecdsa ed25519; do
  ssh-keygen -g -N "" -m PEM -t "${keytype}" -f "dropbear/ssh_host_${keytype}_key"
done

go install github.com/sierrasoftworks/tailservice@5287c60
cp ~/go/bin/tailservice 61tailscale
# ctrl+c once authenticated
echo "tailscale_hostname=myhostname" >tailscale/tailscale.conf
source tailscale/tailscale.conf
TS_AUTHKEY=tskey-auth-XXXXX ./61tailscale/tailservice --name $tailscale_hostname --tcp 222:222 --data-dir tailscale

curl -O https://raw.githubusercontent.com/zbm-dev/zfsbootmenu/refs/tags/v3.0.1/zbm-builder.sh
bash zbm-builder.sh -O -v -O $PWD/cmdline.d:/etc/cmdline.d -O -v -O $PWD/61tailscale:/usr/lib/dracut/modules.d/61tailscale -l zbm -- -u -p dracut-crypt-ssh
```
