variable "vpc_1_cidr" {
  description = "CIDR_lab_tf"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_1_name" {
  description = "Nombre de la VPC"
  type        = string
  default     = "vpc-us-east-1"
}

variable "subnets_cidr" {
  type        = list(string)
  description = "CIDR subredes"
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "subnets_name" {
  type        = list(string)
  description = "Nombre de subredes"
  default     = ["Subred pública 1", "Subred privada 1"]
}

variable "igw_name" {
  type        = string
  description = "Nombre IGW"
  default     = "igw-us-east-1"
}

variable "ingress_cidr" {
  type        = string
  description = "CIDR IGW"
  default     = "0.0.0.0/0"
}