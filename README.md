# ☁️ Gestoría Sur S.L. - Infraestructura Cloud Segura y Automatizada

![Estado](https://img.shields.io/badge/Estado-En%20Desarrollo-blue)  
![Stack](https://img.shields.io/badge/Stack-KVM%20%7C%20OpenTofu%20%7C%20Ansible%20%7C%20Docker-success)  
![Coste](https://img.shields.io/badge/Presupuesto-0%20%E2%82%AC-red)

Proyecto Intermodular (TFG) para el ciclo de **Administración de Sistemas Informáticos en Red (ASIR)**. 
Diseño y despliegue de una arquitectura híbrida (Local-First + AWS) orientada a la seguridad, alta disponibilidad y coste cero para una pyme del sector administrativo.

## 🎯 El Problema (Situación Inicial)
Gestoría Sur S.L. es una empresa de vehículos y tráfico con 15 empleados y ~200 clientes. Manejan datos altamente sensibles (DNI, permisos de circulación), pero sufren de:
- Dispersión documental (memorias USB y correos).
- Ausencia de copias de seguridad estandarizadas y externas.
- Red plana sin segmentar y servidores levantados a mano (sin tolerancia a fallos ni monitorización).

## 💡 La Solución (Arquitectura)
Para erradicar estos problemas técnicos bajo una estricta limitación de hardware (16 GB RAM) y presupuesto (0,00 €), se implementa una solución basada en **Infraestructura como Código (IaC)**:

1. **Virtualización (KVM/libvirt):** Segmentación estricta en 3 máquinas virtuales (DMZ, Red Interna y Monitorización).
2. **Aprovisionamiento (OpenTofu & Ansible):** Creación y configuración desatendida del hardware virtual y sistema operativo.
3. **Servicios Core (Docker Compose):** 
   - **Nextcloud + MariaDB:** Centralización documental segura.
   - **WireGuard:** VPN de alto rendimiento para teletrabajo.
   - **Nginx Proxy:** Terminación TLS para cifrado en tránsito.
4. **Observabilidad Activa:** Stack Prometheus + Grafana con alertas automatizadas.
5. **Continuidad de Negocio (Disaster Recovery):** Backups automatizados y cifrados enviados a la capa gratuita de **AWS S3**.

## 📂 Estructura del Repositorio
- `.github/workflows/`: Pipelines de CI para validación de código estático.
- `docs/`: Documentación, esquemas Mermaid/Draw.io y requisitos.
- `infra/`: Código IaC separado por responsabilidades (`tofu/` para KVM y `ansible/` para configuración).
- `scripts/`: Automatizaciones en Python/Bash (Backups offsite y gestión de VPN).
- `servicios/`: Archivos de orquestación de contenedores (`docker-compose.yml`).

## 📈 Progreso y Bitácora de Desarrollo

### 🗺️ Hoja de Ruta (Roadmap)
- [x] **Fase 1 – Análisis, diseño y preparación del entorno:** Requisitos, diagrama local, auditoría de hardware (3 VMs en 16 GiB RAM), Git/SSH seguro y base KVM/OpenTofu/Ansible/mkcert.
- [ ] **Fase 2.1 – Red virtual y servidores base (IaC):** Definición de redes DMZ/LAN y aprovisionamiento de las 3 VMs con OpenTofu *(En curso)*.
- [ ] **Fase 2.2 – Contenedores, proxy HTTPS y seguridad:** Nginx Proxy, web estática, Nextcloud + MariaDB, WireGuard VPN, firewall y Fail2ban.
- [ ] **Fase 2.3 – Monitorización activa:** Stack Prometheus, Grafana, `node_exporter`, `cAdvisor` y Alertmanager.
- [ ] **Fase 2.4 – Automatización con Python:** Scripts de backups offsite verificables y comprobación de estado.
- [ ] **Fase 2.5 – CI/CD con GitHub Actions:** Pipelines de validación y linting automático en runners de GitHub.
- [ ] **Fase 2.6 – Réplica reducida en AWS (FinOps 0 €):** Despliegue controlado en capa gratuita (abril 2027) y pruebas de recuperación.

### 📝 Registro de Avances (Bitácora)

<details open>
<summary><strong>2026-12-05 — Preparación del anfitrión KVM e inicialización de OpenTofu</strong></summary>

- **Diseño y dimensionamiento definitivo:** Se evaluaron 3 arquitecturas (2, 3 y 5 VMs) sobre un equipo con Intel Core i5-10300H (4 núcleos / 8 hilos), 16 GiB RAM y 328 GB libres en NVMe (`/dev/nvme1n1p3`). Se eligió la arquitectura equilibrada de **3 VMs** (`vm-fw-dmz`, `vm-app-int`, `vm-mon-sec`) con **6 vCPU** y **7.5 GiB de RAM** totales, dejando margen libre para Ubuntu Desktop 26.04.1 LTS.
- **Control de versiones seguro:** Configuración de Git en Linux (`core.autocrlf input`), clave SSH **Ed25519** independiente para Dual Boot y ampliación de `.gitignore` para bloquear claves modernas, archivos `.tfvars`, Ansible Vault e imágenes de disco (`*.qcow2`, `*.img`, `*.iso`).
- **Hipervisor y herramientas IaC:** Instalación de KVM/QEMU (`qemu-system-x86`), `libvirt` (`virsh 12.0.0`), `virt-manager`, `genisoimage`, Ansible (`ansible-core 2.20.1`), `mkcert` (CA local instalada) y OpenTofu. Descarga de la imagen oficial Cloud-Init de Ubuntu Server 24.04 LTS (593 MB) en `/var/lib/libvirt/boot/`.
- **Inicio de `infra/tofu/`:** Creación de `providers.tf` (provider `dmacvicar/libvirt v0.8.3` sobre `qemu:///system`) y `variables.tf`. Validación correcta con `tofu init` y `tofu validate`.
- **Incidencias resueltas:**
  - En Ubuntu 26.04 (`resolute`), `qemu-kvm` es un paquete virtual; se sustituyó por `qemu-system-x86`.
  - Error `NO_PUBKEY 70DF59811A8B9109` al instalar OpenTofu: resuelto añadiendo las dos claves GPG oficiales (`opentofu.gpg` y `opentofu-repo.gpg`) en el archivo de repositorio APT.
</details>

<details>
<summary><strong>Anterior — Análisis inicial y arquitectura</strong></summary>

- Definición de requisitos funcionales y de seguridad para Gestoría Sur S.L. (`docs/requisitos_gestoria.md`).
- Diseño del diagrama inicial de arquitectura local (`docs/diagramas/arquitectura_local.drawio` y `.png`).
- Creación de la estructura base de carpetas del repositorio (`docs/`, `infra/`, `scripts/`, `servicios/`).
</details>

---
*Desarrollado por Agustín Alvarenga.*
