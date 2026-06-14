# Platform Engineer / SRE Command Cheat Sheet

| Category | Command | Purpose |
|---|---|---|
| Kubernetes | `kubectl get pods` | List pods |
| Kubernetes | `kubectl logs <pod>` | View pod logs |
| Kubernetes | `kubectl describe pod <pod>` | View pod details |
| Docker | `docker ps` | List running containers |
| Docker | `docker logs <container>` | View container logs |
| Terraform | `terraform plan` | Preview infrastructure changes |
| Terraform | `terraform apply` | Apply infrastructure changes |
| AWS | `aws sts get-caller-identity` | Check AWS identity |
| AWS/EKS | `aws eks update-kubeconfig --name <cluster>` | Connect to EKS |
| Linux | `df -h` | Check disk |
| Linux | `free -h` | Check memory |
| Linux | `tail -f app.log` | Follow logs |
| Linux | `grep ERROR app.log` | Find errors |
| Networking | `curl https://api.example.com/health` | Test API health |
| Git | `git status` | Check repo status |
