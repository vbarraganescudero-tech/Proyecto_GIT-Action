// Tambien se podria aver planteado asin en vez de todo en el for_each
// despues haber llamado el local en el for_each = local.crear

/*locals {
    crear = {for k,v in var.entorno : k => v if k != "pruebas" || var.crear_pruebas}
}*/