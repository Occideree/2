resource "proxmox_vm_qemu" "cloudinit-example" {
  #vmid        = 100 Proxmox будет назначать следующий свободный номер
  name        = "test-terraform0"
  target_node = "pve"
  agent       = 1
  cpu { 
    cores = 2
    type  = "kvm64"
      }
  memory      = 512

  boot        = "order=scsi0" # has to be the same as the OS disk of the template
  clone       = "web-server-01" # The name of the template
  scsihw      = "virtio-scsi-single"
  kvm = false
  automatic_reboot = true

  # Cloud-Init configuration
  #cicustom   = "vendor=local:snippets/qemu-guest-agent.yml" # /var/lib/vz/snippets/qemu-guest-agent.yml

  nameserver = "1.1.1.1 8.8.8.8"
  ipconfig0  = "ip=192.168.1.10/24,gw=192.168.1.1,ip6=dhcp"

  ciuser     = "root"
  cipassword = "Enter123!"
  sshkeys    = var.ssh_key




  disks {
    scsi {
      scsi0 {
        # We have to specify the disk from our template, else Terraform will think it's not supposed to be there
        disk {
          storage = "local-lvm"
          # The size of the disk should be at least as big as the disk in the template. If it's smaller, the disk will be recreated
          size    = "2G" 
        }
      }
    }
    ide {
      # Some images require a cloud-init disk on the IDE controller, others on the SCSI or SATA controller
      ide1 {
        cloudinit {
          storage = "local-lvm"
        }
      }
    }
  }

  network {
    id = 0
    bridge = "vmbr0"
    model  = "virtio"
  }
}