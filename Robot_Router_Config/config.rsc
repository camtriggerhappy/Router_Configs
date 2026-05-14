# 2026-02-11 14:12:07 by RouterOS 7.21.3
# software id = 49HC-DEQH
#
# model = Groove A-52HPn r2
# serial number = HJN0AWQEB4P
/interface bridge
add admin-mac=04:F4:1C:21:4B:00 auto-mac=no comment=defconf name=bridge
/interface wireless
set [ find default-name=wlan1 ] band=2ghz-b/g/n channel-width=20/40mhz-eC \
    country="united states" disabled=no frequency=2432 installation=outdoor \
    mode=bridge ssid=Team_45 wireless-protocol=802.11
/interface list
add name=WAN
add name=LAN
/interface wireless security-profiles
set [ find default=yes ] authentication-types=wpa-psk,wpa2-psk group-ciphers=\
    tkip,aes-ccm mode=dynamic-keys supplicant-identity=MikroTik \
    unicast-ciphers=tkip,aes-ccm
/ip pool
add name=dhcp ranges=192.168.0.3-192.168.0.254
add name=dhcp_pool1 ranges=192.168.0.10-192.168.0.254
/ip dhcp-server
add address-pool=dhcp interface=bridge name=dhcp1
/interface bridge port
add bridge=bridge comment=defconf interface=ether1
add bridge=bridge comment=defconf interface=wlan1
/interface list member
add interface=ether1 list=WAN
add interface=wlan1 list=LAN
/interface ovpn-server server
add mac-address=FE:6A:66:8B:41:16 name=ovpn-server1
/ip address
add address=192.168.0.1/24 interface=wlan1 network=192.168.0.0
/ip dhcp-client
add disabled=yes interface=wlan1
/ip dhcp-server lease
add address=192.168.0.93 client-id=\
    ff:f8:ce:1b:a1:0:2:0:0:ab:11:47:2:6f:bf:85:ac:24:92 mac-address=\
    2C:CF:67:33:F0:E2 server=dhcp1
/ip dhcp-server network
add address=192.168.0.0/24 dns-server=192.168.0.1 gateway=192.168.0.1 \
    netmask=24
/ip hotspot profile
set [ find default=yes ] html-directory=hotspot
/ipv6 nd
set [ find default=yes ] advertise-dns=yes
/system identity
set name=ROBOT_ASTRO
