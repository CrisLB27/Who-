module "network" {
  source = "./modules/network"
}

module "compute" {
  source           = "./modules/compute"
  PublicSubnet1_id = module.network.PublicSubnet1_id
  sg_frontend_id = module.network.sg_frontend_id
}
