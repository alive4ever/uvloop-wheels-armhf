set -e
adduser -D builder
passwd -d builder
if ! command -v patchelf >/dev/null 2>&1 ; then
	apk update
	apk add patchelf
fi
tar -cf - . | su -l builder -c 'tar -C /home/builder -xf -'
