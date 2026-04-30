# Stack: Infra / DevOps (Terraform, Docker, Ansible)

## Quality gates — alla gröna innan review

**Terraform:**
```sh
terraform fmt -check -recursive
terraform validate
tflint
terraform plan   # granska output — inga oväntade destroy
```

**Docker:**
```sh
docker build -t project:test .
hadolint Dockerfile
```

**Ansible:**
```sh
ansible-lint
ansible-playbook --syntax-check site.yml
```

## Testmönster

- Terraform: `terratest` för integrationstester (skapar verkliga resurser — kör med `TEST=1`)
- Docker: bygg och kör `docker run --rm project:test <healthcheck>`
- Ansible: `molecule` för role-tester

## Vanliga gotchas

- **Terraform state** — aldrig manuella ändringar i molnet utan att uppdatera state (`terraform import`)
- **Secrets** — aldrig i `.tf`-filer eller Ansible-playbooks i klartext. Använd `vault`, `sops` eller env-variabler
- **`terraform destroy`** — alltid bekräfta med användaren först. Är destruktiv.
- **Docker layers** — kopiera `package.json`/`go.mod` INNAN källkod för att utnyttja build-cache
- **Ansible idempotens** — varje task ska vara säker att köra flera gånger

## Konventioner

- Terraform: en modul per tjänst, `variables.tf` + `outputs.tf` separata
- Namnschema: `<projekt>-<miljö>-<resurs>` t.ex. `myapp-prod-db`
- Taggning: `project`, `environment`, `managed-by=terraform` på alla molnresurser
- Preferred providers: Hetzner, Cloudflare, Fly.io — undvik vendor lock-in
