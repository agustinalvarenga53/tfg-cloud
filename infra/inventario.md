# Inventario del Entorno Base — Gestoría Sur S.L.

Entorno de laboratorio local virtualizado sobre **KVM/libvirt** y aprovisionado mediante **OpenTofu** (enfoque *Local-First* con presupuesto 0,00 €; la réplica reducida en AWS se desplegará en la fase final).

## Tabla de componentes y direccionamiento

| Componente | Rol / Servicios principales | Sistema Operativo | vCPU | RAM | Disco (`qcow2`) | Red / Subred | IP fija |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- | :--- |
| **Host Local** | Hipervisor KVM/libvirt (`virt-manager`), OpenTofu, Ansible y CA local (`mkcert`) | Ubuntu Desktop 26.04.1 LTS | 4 núcleos (8 hilos) | 16 GiB totales (~8 GiB libres) | 328 GB libres (NVMe) | `net-wan-dmz` (NAT) | `192.168.100.1/24` |
| **`vm-fw-dmz`** | Cortafuegos/Router, *SSH Bastion*, Nginx Proxy HTTPS, web corporativa y WireGuard VPN | Ubuntu Server 24.04 LTS | 2 vCPU | 1.5 GiB | 20 GB (SO) | `net-wan-dmz` (`ens3`)<br>`net-lan-int` (`ens4`) | `192.168.100.10/24`<br>`10.10.20.10/24` |
| **`vm-app-int`** | Contenedores Docker Compose (Nextcloud + MariaDB) y scripts Python (backups/estado) | Ubuntu Server 24.04 LTS | 2 vCPU | 4.0 GiB | 25 GB (SO) + 35 GB (`/srv/datos`) | `net-lan-int` (aislada) | `10.10.20.20/24`<br>*(GW: `10.10.20.10`)* |
| **`vm-mon-sec`** | Monitorización en Docker Compose (Prometheus, Grafana y Alertmanager) | Ubuntu Server 24.04 LTS | 2 vCPU | 2.0 GiB | 25 GB (SO) | `net-lan-int` (aislada) | `10.10.20.30/24`<br>*(GW: `10.10.20.10`)* |

## Resumen de recursos y diseño de red

- **Total asignado a VMs:** 6 vCPU (ratio 0.75:1 sobre 8 hilos con modo `host-passthrough`), **7.5 GiB de RAM** (~8.1 GiB con sobrecarga QEMU) y **105 GB virtuales** con *thin provisioning* (`qcow2` sobre imagen base Cloud-Init `ubuntu-24.04-base.qcow2`).
- **Margen libre para el anfitrión:** ~8 GiB de RAM y >290 GB físicos en NVMe para trabajar con fluidez.
- **Segmentación real:** La red `net-lan-int` (`10.10.20.0/24`) está configurada en libvirt en modo `none` (sin IP en el host). Todo acceso administrativo hacia `vm-app-int` y `vm-mon-sec` entra únicamente mediante **SSH con clave pública Ed25519** saltando a través de `vm-fw-dmz` (*ProxyJump*), sin exposición de puertos en el router doméstico.
