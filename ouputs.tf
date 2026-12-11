output "instance_ids" {

  value = {

    for name, server in module.ec2_servers :

    name => server.instance_id

  }

}

output "public_ips" {

  value = {

    for name, server in module.ec2_servers :

    name => server.public_ip

  }

}
