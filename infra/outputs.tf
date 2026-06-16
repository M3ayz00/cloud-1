output "vm_ips" {
  value = [
    for instance in google_compute_instance.vm :
    instance.network_interface[0].access_config[0].nat_ip
  ]
}

output "primary_vm_ip" {
  value = google_compute_instance.vm[0].network_interface[0].access_config[0].nat_ip
}

output "ssh_user" {
  value = var.ssh_user
}

output "ansible_inventory" {
  value = join("\n", concat(
    ["[web]"],
    [
      for instance in google_compute_instance.vm :
      "${instance.network_interface[0].access_config[0].nat_ip} ansible_user=${var.ssh_user} ansible_ssh_private_key_file=${var.ssh_private_key_path} ansible_ssh_common_args='-o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null'"
    ]
  ))
}
