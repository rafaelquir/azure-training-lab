# Cost Control

## Cost Strategy
This project is meant for temporary Azure labs. Cost control is a first-class design goal.

## Main Decisions That Reduce Cost
- Consumption plan for Azure Functions
- Standard LRS Storage Account
- Optional development VM disabled by default
- Low-cost default VM size: `Standard_B1s`
- No premium AI, GPU, monitoring, or enterprise networking in V1
- No remote state resources yet

## Resources Most Likely To Generate Noticeable Cost
- Virtual Machine when enabled
- Public IP for the VM when enabled
- Storage usage beyond small lab workloads
- Function executions if the lab is used heavily

## Recommendations For Instructors And Students
- Disable the VM when it is not needed.
- If you already have an external Ubuntu VPS, keep the Azure VM disabled unless the class specifically needs an Azure-hosted machine.
- Keep public VM access off unless a class scenario requires it.
- Destroy the lab after the session.
- Avoid changing SKUs to larger sizes unless the course explicitly needs it.
- Review the Terraform plan before applying.

## Future Cost-Sensitive Extensions
Future versions may add CI, remote state, monitoring, or app workloads, but those should remain optional and documented with explicit cost notes.
