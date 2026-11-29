project_name = "DevOps Learning Platform"

environment = "production"

owner = "Platform Engineering Team"

enable_monitoring = true

monitoring_level = "advanced"

services = {

  frontend = {
    port        = 3000
    replicas    = 3
    description = "Production React frontend"
  }

  backend = {
    port        = 5000
    replicas    = 4
    description = "Production Node.js backend"
  }

  database = {
    port        = 5432
    replicas    = 2
    description = "Production PostgreSQL database"
  }

}

tags = {
  Team     = "Platform"
  Project  = "Production"
  Critical = "true"
}