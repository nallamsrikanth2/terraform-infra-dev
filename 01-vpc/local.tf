locals {
  az_names = slice(data.aws_availability_zones.az_names.names, 0, 2)
}