variable "ec2_specs" {
  description = "Parametros de la instancia"
  type        = map(string)
  default = {
    "ami"           = "ami-05ffe3c48a9991133",
    "instance_type" = "t2.micro"
  }
}

variable "vm_names" {
  type        = list(string)
  description = "Nombres de vms"
  default     = ["vm-web-us-east-1"]
}

variable "PublicSubnet1_id" {
  description = "ID de la subred pública"
  type = string
}

variable "sg_frontend_id" {
  description = "ID del grupo de seguridad"
  type = string
}