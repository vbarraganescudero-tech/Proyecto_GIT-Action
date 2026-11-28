output "ip_publicas" {
  description = "ip publica de cada instancia"
  value       = { for k, v in module.servidor : k => v.ip_publica }
}

output "conexiones" {
  description = "conexiones por ssh a cada instancia"
  value       = { for k, v in module.servidor : k => "ssh ubuntu@${v.ip_publica}" }
}



