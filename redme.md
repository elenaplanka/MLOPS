Данный проект не есть единое решение, каждый модуль делался отдельно.
В планах собрать это в единый pipline, прошу оценить пока то, что опубликовано:

** Этап 1. Все задачи  этапа  выполнены в ноутбуке ML_OPS.ipynb **
├── ML_OPS.ipynb #  после блоков кода  содержится отчет с benchmark-тестами
├── UCI_Credit_card.csv  #  данные для загрузки в модель
** Этап 2. Cloud Infrastructure as Code выполнено на ресурсах VK Cloud  ** # из-за ограничений в квотировании некоторые ресурсы  закомментированы - так как выгрузила свой проект без правок
├── my_project_TF/
│   ├── keypair.tf
│   ├── main.tf
│   ├── secret.tfvars
│   ├── variables.tf
│   └── vkcs_provider.tf
├── my_project_TF_K8S/
│   ├── vk_k8s
│   │   ├── cluster.tf
│   │   ├── data.tf
│   │   ├── locals.tf
│   │   ├── main.tf
│   │   ├── node_groups.tf
│   │   ├── secret.tfvars
│   │   ├── service_account_Redme
│   │   ├── terraform.tfvars
│   │   └── variables.tf
│   └── vk_network
│       ├── local.tf
│       ├── main.tf
│       ├── outputs.tf
│       ├── secret.tfvars
│       ├── security-group.tf
│       ├── static-ip.tf
│       ├── terraform.log
│       ├── terraform.tfvars
│       ├── variables.tf
│       └── vpc.tf
** Этап 3. Контейнеризация и оркестрация  **
├── my_project_Docker/ # для  примера разворота  протсого  nginx  сервиса
│   ├── backend
│   │   └── Dockerfile
│   ├── docker-compose.yml
│   ├── frontend
│   │   └── Dockerfile
│   ├── nginx
│   │   └── nginx.conf
│   └── tree.md
├── K8S_manifests/  # взят из рабочего проекта, описание для сервиса базы инвентаризации  cmdb 
│   ├── app-config.yaml
│   ├── app_frontend_deploy.yaml
│   ├── ingress_datagerry.yaml
│   ├── secret.yaml
│   └── services.yaml
** Этап 4. CI/CD-пайплайн ** # для сборки сервиса этапа 3
├── .git/
│   ├──workflows/
       ├──ci_cd.yml 