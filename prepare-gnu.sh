set -e
useradd -m builder
passwd -d builder
if ! command -v patchelf ; then
	apt-get update
	apt-get install -y patchelf
fi
tar -cf - . | su -l builder -c 'tar -C /home/builder -xf -'
