# Lista de instancias definidas en HCL
variable "instancias" {
  description = "Definición de múltiples instancias"
  type = list(object({
    nombre      = string
    tipo        = string
    ubicacion   = string
    estado      = string
  }))
  default = [
    {
      nombre    = "instancia-01"
      tipo      = "t2.micro"
      ubicacion = "us-east-1a"
      estado    = "activa"
    },
    {
      nombre    = "instancia-02"
      tipo      = "t2.small"
      ubicacion = "us-east-1b"
      estado    = "inactiva"
    },
    {
      nombre    = "instancia-03"
      tipo      = "t2.medium"
      ubicacion = "us-west-2a"
      estado    = "activa"
    }
  ]
}