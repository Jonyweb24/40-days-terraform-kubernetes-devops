project_name = "DevOps Learning Platform"

environment = "testing"

owner = "QA Team"

enable_monitoring = true

monitoring_level = "advanced"

services = {

  frontend = {
    port        = 3000
    replicas    = 2
    description = "React frontend testing"
  }

  backend = {
    port        = 5000
    replicas    = 2
    description = "Node.js backend testing"
  }

  database = {
    port        = 5432
    replicas    = 1
    description = "PostgreSQL testing database"
  }

}

tags = {
  Team    = "QA"
  Project = "Testing"
}