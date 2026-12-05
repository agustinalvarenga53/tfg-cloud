# Almacén (Storage Pool) donde KVM guardará los discos de las VMs
resource "libvirt_pool" "gestoria_pool" {
  name = "gestoria-sur-pool"
  type = "dir"
  target {
    path = var.pool_path
  }
}

# Volumen base de solo lectura (plantilla maestra Ubuntu 24.04 Cloud-Init)
resource "libvirt_volume" "ubuntu_base" {
  name   = "ubuntu-24.04-base.qcow2"
  pool   = libvirt_pool.gestoria_pool.name
  source = var.base_image_path
  format = "qcow2"
}
