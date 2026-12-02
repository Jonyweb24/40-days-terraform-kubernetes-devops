output "backend-type" {
  value = "Local Backend"
}

output "state_file_location" {
  value = "state/terraform.day-13.tfstate"
}

output "generated_files" {
  value = [
    local_file.backend_info.filename,
    local_file.team_config.filename
  ]
}