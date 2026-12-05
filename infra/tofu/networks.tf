# Red perimetral (DMZ): conecta el anfitrión e Internet con vm-fw-dmz
resource "libvirt_network" "net_wan_dmz" {
  name      = "net-wan-dmz"
  mode      = "nat"
  domain    = "gestoriasur.internal"
  addresses = ["192.168.100.0/24"]
  autostart = true

  dhcp {
    enabled = false
  }
}

# Red privada interna (LAN aislada): switch virtual puro sin salida directa al host
resource "libvirt_network" "net_lan_int" {
  name      = "net-lan-int"
  mode      = "none"
  domain    = "lan.gestoriasur.internal"
  autostart = true
}
