resource "local_file" "inventario" {
  filename        = "${path.module}/hosts"
  file_permission = "0644"
  content = templatefile("${path.module}/inventario.tftpl", {
    ip_flotante = openstack_networking_floatingip_v2.fip_vm1.address
    ip_interna  = openstack_compute_instance_v2.vm2.network[0].fixed_ip_v4
  })
}
