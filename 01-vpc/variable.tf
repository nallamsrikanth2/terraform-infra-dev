# vpc
variable "project_name" {
    type = string
  
}

variable "environment" {
    type = string
  
}

variable "common_tags" {
    type = map
  
}

variable "vpc_tags" {
    type = map
    default = {}
  
}

variable "cidr_block" {
    type = string
    default = "10.0.0.0/16"
  
}

# igw
variable "igw_tags" {
    type = map
    default = {}
}

# public_subnets

variable "public_subnets_cidrs" {
    
    type = list
        validation {
                condition = length(var.public_subnets_cidrs) == 2
                error_message = "please provide two public_subnet_cidrs"
        }
        
}

variable "public_subnet_tags" {
  type = map
  default = {}
}


# private_subnets

variable "private_subnets_cidrs" {
    
    type = list
        validation {
                condition = length(var.private_subnets_cidrs) == 2
                error_message = "please provide two private_subnet_cidrs"
        }
        
}

variable "private_subnet_tags" {
  type = map
  default = {}
}


# database_subnet

variable "database_subnets_cidrs" {
    
    type = list
        validation {
                condition = length(var.database_subnets_cidrs) == 2
                error_message = "please provide two database_subnet_cidrs"
        }
        
}

variable "database_subnet_tags" {
  type = map
  default = {}
}

# nat_gateway

variable "nat_gateway_tags" {
    type = map
    default = {}
}

# route table

variable "public-route_table_tags" {
    type = map
    default = {}
}

variable "private-route_table_tags" {
    type = map
    default = {}
}

variable "database-route_table_tags" {
    type = map
    default = {}
}

# peering

variable "is_peering_required" {
    type = bool
    default = false
}

variable "acceptor_id" {
    type = string
    default = ""
  
}

