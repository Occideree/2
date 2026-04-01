terraform {
  required_providers {
    proxmox = {
      source  = "Telmate/proxmox" #провайдер
      version = "3.0.2-rc07" #версия провайдера
    }
  }
}

provider "proxmox" {
  # Configuration options

    # URL API сервера Proxmox
  pm_api_url = "https://localhost:8006/api2/json"
  
  # Данные для авторизации (токен или логин/пароль), полученные в proxmox
  pm_api_token_id     = var.pm_api_token_id
  pm_api_token_secret = var.pm_api_token_secret #UUID
  
  # Отключаем проверку SSL, если используется самоподписанный сертификат
  pm_tls_insecure = true
}