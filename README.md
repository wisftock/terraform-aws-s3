# Documentación del Módulo Terraform para AWS S3

Este módulo Terraform implementa un bucket S3 en AWS con configuraciones avanzadas para seguridad, versionado, encriptación y gestión del ciclo de vida de objetos.

## Recursos Implementados

    Bucket S3 Básico (aws_s3_bucket.this)

        Crea el bucket con el nombre especificado

        Aplica tags estándar

    Versionado (aws_s3_bucket_versioning.this)

        Habilita/deshabilita el versionado de objetos

    Encriptación (aws_s3_bucket_server_side_encryption_configuration.this)

        Configura encriptación SSE-S3 (por defecto) o KMS

    Bloqueo de Acceso Público (aws_s3_bucket_public_access_block.this)

        Restricciones de acceso público según mejores prácticas de seguridad

    Logging (aws_s3_bucket_logging.this)

        Habilita logging de acceso al bucket (opcional)

    Gestión del Ciclo de Vida (aws_s3_bucket_lifecycle_configuration.this)

        Reglas para transición entre clases de almacenamiento y expiración de objetos

#### Comandos para la ejecución

```
terraform init
terraform fmt
terraform validate
terraform plan -out=tfplan
terraform apply
```

#### Si se desea eliminar usar (está configurado para borrar el bucket independentemente si tiene contenido)

```
terraform destroy
```
