project_name = "DevOps Learning Platform"

environment = "development"

owner = "Development Team"

enable_monitoring = true

monitoring_level = "basic"

services = {
  frontend = {
    port        = 3000
    replicas    = 1
    description = "React frontend development"
  }
  backend = {
    port        = 5000
    replicas    = 1
    description = "Node.js backend development"
  }
  database = {
    port        = 5432
    replicas    = 1
    description = "PostgreSQL development database"
  }
}

tags = {
  Team    = "Development"
  Project = "Learning"
}