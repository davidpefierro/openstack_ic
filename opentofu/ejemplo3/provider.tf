terraform {
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 3.0"
    }
  }
}

# Las credenciales NO se escriben aquí. Hay dos formas de proporcionarlas:
#
# 1. Con el fichero openrc: ejecuta "source proyecto-openrc.sh" y deja este
#    bloque vacío (el provider lee las variables OS_*).
# 2. Con clouds.yaml: descomenta la línea de abajo y pon el nombre de tu cloud.
provider "openstack" {
  # cloud = "nombre"
}
