# Orquestación de infraestructura en OpenStack

Ejemplos de orquestación de escenarios en OpenStack con **Heat** y **OpenTofu**, para el módulo de Proyecto Intermodular (PI).

* **Ejemplo 1**: Instancia con IP flotante
* **Ejemplo 2**: Instancia que arranca desde un volumen, con un disco extra
* **Ejemplo 3**: Dos instancias (una con IP flotante) conectadas a una nueva red y un nuevo router. Es el escenario de la tarea 6: se despliega con Heat y con OpenTofu.

## Estructura

```
heat/ejemploN/       template.yaml y env (parámetros)
opentofu/ejemploN/   provider.tf, variables.tf, main.tf y outputs.tf
```

## Credenciales

Los ejemplos no llevan credenciales. Puedes usar el fichero `openrc` (`source proyecto-openrc.sh`) o un `clouds.yaml` descargado de Horizon (*Project → API Access*). Con `clouds.yaml`, en OpenTofu descomenta `cloud = "nombre"` en `provider.tf`, y en el cliente de OpenStack usa `OS_CLOUD=nombre`.

**No subas a Git** `clouds.yaml`, `secure.yaml`, el `openrc` ni `terraform.tfvars`.

## Heat

```
cd heat/ejemplo3
openstack stack create -t template.yaml -e env nombre_pila
openstack stack output show nombre_pila --all
openstack stack delete nombre_pila
```

Modifica antes el fichero `env` con tus valores.

## OpenTofu

```
cd opentofu/ejemplo3
cp terraform.tfvars.example terraform.tfvars   # y pon tus valores
tofu init
tofu apply
tofu destroy
```
