# output "az_names" {
#     value = data.aws_availability_zones.az_names
  
# }


output "vpc_id" {
    value = aws_vpc.main.id
  
}

output "public-subnet_ids" {
    value = aws_subnet.public[*].id
  
}

output "private-subnet_ids" {
    value = aws_subnet.private[*].id
  
}

output "database-subnet_ids" {
    value = aws_subnet.database[*].id
  
}

output "database_subnet_group" {
    value = aws_db_subnet_group.database_subnet_group[*].id
  
}

output "database_subnet_group_name" {
    value = aws_db_subnet_group.database_subnet_group.name
  
}