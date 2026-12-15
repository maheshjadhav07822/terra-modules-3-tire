provider "aws" {
    region = var.my-region
  
}

module "vpc" {
  source="./modules/vpc"
  cidr_block = var.vpc_cidr
  web_cidr = var.web_cidr
  db_cidr = var.db_cidr
  app_cidr = var.app_cidr
  web-az=var.app-az 
  app-az = var.app-az
  db-az = var.db-az
}

module "security" {
    source = "./modules/security"
    vpc-id=var.module.vpc.vpc_id   #hi vpc madhe o/p la mension kela aahe 
    vpc_cidr = var.vpc_cidr
    web_cidr=var.web_cidr
    db_cidr=var.db_cidr 
    app_cidr=var.app_cidr
}

module "web" {
  source = "./modules/web"
  web-sub-id = vpc.web-sub-id
  web-sg-id = module.security.web-sg-id
  ins-type = var.ins-type
  myami =var.myami
  mykey = var.mykey
}

module "app" {
  source = "./modules/app"
  ins-type = var.ins-type
  myami =var.myami
  mykey = var.mykey
  app-sub-id = module.vpc.app-sub-id
  app-sg-id = module.security.app-sg-id
}

module "db" {
  source = "./modules/db" 
  db-sg-grp = module.security.db-sg-id
  db-ins-type = var.db-ins-type
  username = var.user 
  password = var.password 
  storage = var.storage
  sub_grp = module.vpc.subnet-grp-id
}
