variable "admin_user" {
  description = "Usuario administrador que creará Cloud-Init dentro de cada VM"
  type        = string
  default     = "sysadmin"
}

variable "ssh_public_key_path" {
  description = "Ruta local a tu clave pública SSH en Ubuntu Desktop"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "base_image_path" {
  description = "Ruta local de la imagen Cloud-Init de Ubuntu Server 24.04 LTS"
  type        = string
  default     = "/var/lib/libvirt/boot/noble-server-cloudimg-amd64.img"
}

variable "pool_path" {
  description = "Carpeta donde KVM guardará los discos virtuales de Gestoría Sur"
  type        = string
  default     = "/var/lib/libvirt/images/gestoria-sur"
}
