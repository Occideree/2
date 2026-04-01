#тут вписываем свой ssh ключ
variable "ssh_key" {
 description = "My SSH public key"
 type        = string
}

variable "password" {
 description = "my PVE password"
 type        = string
 default     = "enter_your_proxmox_password"
}

variable "pm_api_token_id" {
 description = "token_id"
 type        = string
}

variable "pm_api_token_secret" {
 description = "token_secret"
 type        = string
}