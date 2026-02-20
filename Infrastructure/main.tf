


module "vpc" {
    source = "./modules/vpc"

    region = var.region
    project_name = var.project_name
    vpc_cidr = var.vpc_cidr
    pub_sub_1a_cidr = var.pub_sub_1a_cidr
    pub_sub_2b_cidr = var.pub_sub_2b_cidr
    pri_sub_3a_cidr = var.pri_sub_3a_cidr
    pri_sub_4b_cidr = var.pri_sub_4b_cidr
    pri_sub_5a_cidr = var.pri_sub_5a_cidr
    pri_sub_6b_cidr = var.pri_sub_6b_cidr
    

  
}

#Module for NAT gateway
module "nat" {
    source = "./modules/NAT"

    pub_sub_1a_id = module.vpc.pub_sub_1a_id # fetching the public subnet 1a id from vpc module output
    pub_sub_2b_id = module.vpc.pub_sub_2b_id
    pri_sub_3a_id = module.vpc.pri_sub_3a_id
    pri_sub_4b_id = module.vpc.pri_sub_4b_id
    pri_sub_5a_id = module.vpc.pri_sub_5a_id
    pri_sub_6b_id = module.vpc.pri_sub_6b_id
    igw_id = module.vpc.igw_id
    vpc_id = module.vpc.vpc_id
    
}


#Module for security group
module "security-group" {
    source = "./modules/SG"

    vpc_id = module.vpc.vpc_id

  
}

#Module for RDs instance
module "rds" {
    source = "./modules/RDS"
 
    pri_sub_5a_id = module.vpc.pri_sub_5a_id
    pri_sub_6b_id = module.vpc.pri_sub_6b_id
    db_sg_id = module.security-group.db_sg_id
    db_username = var.db_username
    db_password = var.db_password



}

#Module for key pair
module "key" {
    source = "./modules/Key"
}

#Module for ALB
module "alb" {
    source = "./modules/Alb"

    project_name = var.project_name
    alb_sg_id = module.security-group.alb_sg_id
    pub_sub_1a_id = module.vpc.pub_sub_1a_id
    pub_sub_2b_id = module.vpc.pub_sub_2b_id
    vpc_id = module.vpc.vpc_id

}

#Module for ASG
module "asg" {
  source = "./modules/ASG"

  project_name   = module.vpc.project_name
  key_name       = module.key.key_name
  client_sg_id   = module.security-group.client_sg_id
  pri_sub_3a_id = module.vpc.pri_sub_3a_id
  pri_sub_4b_id = module.vpc.pri_sub_4b_id
  tg_arn         = module.alb.tg_arn
  lt_instance_type = var.lt_instance_type

}


# # create cloudfront distribution 
# module "cloudfront" {
#   source = "../modules/cloudfront"
#   certificate_domain_name = var.certificate_domain_name
#   alb_domain_name = module.alb.alb_dns_name
#   additional_domain_name = var.additional_domain_name
#   project_name = module.vpc.project_name
# }


# # Add record in route 53 hosted zone

# module "route53" {
#   source = "../modules/route53"
#   cloudfront_domain_name = module.cloudfront.cloudfront_domain_name
#   cloudfront_hosted_zone_id = module.cloudfront.cloudfront_hosted_zone_id

# }