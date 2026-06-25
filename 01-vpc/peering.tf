resource "aws_vpc_peering_connection" "peering" {
 count = var.is_peering_required ? 1 : 0
 peer_vpc_id   = aws_vpc.main.id # requestor
 vpc_id        = data.aws_vpc.default.id # acceptor 
 
tags = merge(
    var.common_tags,
    {
        Name = "${var.project_name}-${var.environment}"
    }
)
}


resource "aws_route" "public-route_peering" {
  count = var.is_peering_required && var.acceptor_id == "" ? 1 : 0
  route_table_id            = aws_route_table.public_route-table.id
  destination_cidr_block    = data.aws_vpc.default.cidr_block
  vpc_peering_connection_id =  aws_vpc_peering_connection.peering[0].id
}


resource "aws_route" "private-route_peering" {
  count = var.is_peering_required && var.acceptor_id == "" ? 1 : 0
  route_table_id            = aws_route_table.private_route-table.id
  destination_cidr_block    = data.aws_vpc.default.cidr_block
  vpc_peering_connection_id =  aws_vpc_peering_connection.peering[0].id
}


resource "aws_route" "database-route_peering" {
  count = var.is_peering_required && var.acceptor_id == "" ? 1 : 0
  route_table_id            = aws_route_table.database_route-table.id
  destination_cidr_block    = data.aws_vpc.default.cidr_block
  vpc_peering_connection_id =  aws_vpc_peering_connection.peering[0].id
}


resource "aws_route" "main_route_peering" {
  count = var.is_peering_required && var.acceptor_id == "" ? 1 : 0
  route_table_id            = data.aws_route_table.main.id
  destination_cidr_block    = aws_vpc.main.cidr_block
  vpc_peering_connection_id =  aws_vpc_peering_connection.peering[0].id
}
