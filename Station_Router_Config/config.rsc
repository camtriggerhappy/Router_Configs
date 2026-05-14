# 2026-02-11 13:29:26 by RouterOS 7.21.3
# software id = BN9I-B0C8
#
# model = Groove A-52HPn r2
# serial number = HHG0A7W9KMF
/interface bridge
add admin-mac=F4:1E:57:9C:B6:5A auto-mac=no comment=defconf name=bridge \
    port-cost-mode=short protocol-mode=none
/interface wireless
set [ find default-name=wlan1 ] band=2ghz-b/g/n channel-width=20/40mhz-XX \
    country="united states" disabled=no frequency=auto installation=outdoor \
    mode=station-bridge ssid=Team_45 wireless-protocol=nv2-nstreme-802.11
/interface list
add name=WAN
add name=LAN
/interface lte apn
set [ find default=yes ] ip-type=ipv4 use-network-apn=no
/interface wireless security-profiles
set [ find default=yes ] authentication-types=wpa-psk,wpa2-psk group-ciphers=\
    tkip,aes-ccm mode=dynamic-keys supplicant-identity=MikroTik \
    unicast-ciphers=tkip,aes-ccm
/interface bridge port
add bridge=bridge comment=defconf ingress-filtering=no interface=ether1 \
    internal-path-cost=10 path-cost=10
add bridge=bridge comment=defconf ingress-filtering=no interface=wlan1 \
    internal-path-cost=10 path-cost=10
/ip firewall connection tracking
set udp-timeout=10s
/ip settings
set max-neighbor-entries=8192
/ipv6 settings
set disable-ipv6=yes max-neighbor-entries=8192
/interface list member
add interface=wlan1 list=WAN
add interface=ether1 list=LAN
/interface ovpn-server server
add auth=sha1,md5 mac-address=FE:90:A1:50:CC:1D name=ovpn-server1
/ip address
add address=192.168.0.2/24 disabled=yes interface=wlan1 network=192.168.0.0
add address=192.168.0.2/24 disabled=yes interface=ether1 network=192.168.0.0
add address=192.168.0.2/24 interface=ether1 network=192.168.0.0
/ip dhcp-client
add disabled=yes interface=bridge
/ip hotspot profile
set [ find default=yes ] html-directory=hotspot
/ip ipsec profile
set [ find default=yes ] dpd-interval=2m dpd-maximum-failures=5
/routing bfd configuration
add disabled=no interfaces=all min-rx=200ms min-tx=200ms multiplier=5
/system identity
set name=ASTRO_STATION
