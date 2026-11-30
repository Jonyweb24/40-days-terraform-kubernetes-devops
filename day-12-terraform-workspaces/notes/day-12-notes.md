# Day 12 - Terraform Workspaces

## Topics
- Terraform Workspaces
- Default Workspace
- Development Workspace
- Testing Workspace
- Production Workspace
- Workspace Switching
- Workspace State Isolation
- terraform.workspace
- Workspace-based Configuration
- Workspace vs Separate Backend

## Project
Multi-Environment Workspace Manager

## Workspaces
- default
- development
- testing
- production

## What I Learned
1. Workspace creates a separate state context.
2. Default workspace exists automatically.
3. terraform workspace new creates a workspace.
4. terraform workspace select switches workspace.
5. terraform.workspace returns active workspace name.
6. Each workspace maintains separate state.
7. Workspace configuration can be selected using locals.
8. Resource names should include environment identifiers.
9. Workspaces are not complete security boundaries.
10. Production may need separate backend and access control.

## Commands
- terraform workspace show
- terraform workspace list
- terraform workspace new
- terraform workspace select
- terraform workspace delete
- terraform state list
- terraform state show
- terraform output