output "web_eip" {
    value = aws_eip.nat_eip_web.public_ip
  
}

output "db_eip" {
    value = aws_eip.nat_eip_db.public_ip
  
}

output "web_nat" {
  value = aws_nat_gateway.nat_gateway_web.id
}

output "db_nat" {
  value = aws_nat_gateway.nat_gateway_db.id
}