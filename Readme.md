# Terraform AWS Nginx Infrastructure Project 🚀

This project provisions AWS infrastructure using Terraform and automatically deploys an Nginx web server inside a Docker container on an EC2 instance.

## 📌 Features

- Create custom VPC
- Create Subnet
- Attach Internet Gateway
- Configure Default Route Table
- Configure Default Security Group
- Create AWS Key Pair from local SSH key
- Launch EC2 Instance
- Auto install Docker using `user_data`
- Run Nginx container on port `8080`
- Output EC2 Public IP

---

## 🛠️ Tech Stack

- Terraform
- AWS (EC2, VPC, Subnet, Security Group, Route Table, IGW)
- Linux (Amazon Linux 2)
- Docker
- Nginx

---

## 📁 Project Structure

```text
.
├── main.tf
├── entry-script.sh
├── terraform.tfvars.example
├── .gitignore
├── README.md
└── imgs/
    ├── ip8080.png
    └── terminal.png
```

## output
ip_adds:8080
![App](imgs/ip8080.png)

terminal
![App](imgs/terminal.png)
