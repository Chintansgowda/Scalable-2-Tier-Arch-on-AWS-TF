#VPC Outputs 
output "pub_sub_1a_id" {
  value = module.vpc.pub_sub_1a_id
}

output "pub_sub_2b_id" {
  value = module.vpc.pub_sub_2b_id
}

output "pri_sub_3a_id" {
  value = module.vpc.pri_sub_3a_id
}

output "pri_sub_4b_id" {
  value = module.vpc.pri_sub_4b_id
}

output "pri_sub_5a_id" {
  value = module.vpc.pri_sub_5a_id
}

output "pri_sub_6b_id" {
  value = module.vpc.pri_sub_6b_id
}

output "igw_id" {
  value = module.vpc.igw_id
}

output "vpc_id" {
  value = module.vpc.vpc_id
}


#NAT Gateway Outputs
output "web_nat" {
  value = module.nat.web_nat
}

output "db_nat" {
  value = module.nat.db_nat
}

output "web_eip" {
  value = module.nat.web_eip
}

output "db_eip" {
  value = module.nat.db_eip
}

#Security Group Outputs
output "web_sg_id" {
  value = module.security-group.client_sg_id
}

output "db_sg_id" {
  value = module.security-group.db_sg_id
}

output "alb_sg_id" {
    value = module.security-group.alb_sg_id
  
}

#RDS Outputs
output "db_endpoint" {
  value = module.rds.db_endpoint
}

output "db_username" {
  value = module.rds.db_username
}


#Key Pair Output
output "key_name" {
    value = module.key.key_name
}


#ALB Outputs
output "alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "tg_arn" {
  value = module.alb.tg_arn
}