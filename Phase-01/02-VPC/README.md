# Topic 02: VPC

Tasks: [Tasks.md](Tasks.md) · All commands: [Commands.md](Commands.md)

## Folders

- `Scripts/` — runnable step scripts

## Terms

- **VPC:** private virtual network (`10.0.0.0/16`)
- **Subnet:** IP slice inside VPC (`10.0.1.0/24`)
- **IGW:** Internet Gateway for public access
- **Route Table:** traffic rules for subnets
- **Security Group:** virtual firewall for instances

## Run Scripts

```sh
./Phase-01/02-VPC/Scripts/01-create-vpc.sh             # create vpc
./Phase-01/02-VPC/Scripts/02-create-subnets.sh         # create public & private subnets
./Phase-01/02-VPC/Scripts/03-create-routing.sh         # create igw & route table
./Phase-01/02-VPC/Scripts/04-create-security-group.sh  # create web security group
./Phase-01/02-VPC/Scripts/05-delete-vpc.sh             # delete vpc resources
./Phase-01/02-VPC/Scripts/run-all.sh                   # run steps 1-4
```

## Quick Practice

```sh
eval "$(floci aws env -o text)"                                 # connect terminal
cd Phase-01/02-VPC                        # open topic folder
VPC_ID=$(aws ec2 create-vpc --cidr-block 10.0.0.0/16 --query 'Vpc.VpcId' --output text)  # create vpc
aws ec2 create-subnet --vpc-id "$VPC_ID" --cidr-block 10.0.1.0/24                        # create subnet
aws ec2 describe-vpcs --vpc-ids "$VPC_ID"                       # inspect vpc
aws ec2 delete-vpc --vpc-id "$VPC_ID"                           # delete empty vpc
```

## UI

Open `http://localhost:4566` → **Compute**

## Parts & Flags Explained

| Part / Flag                         | Meaning                            |
| ----------------------------------- | ---------------------------------- |
| `./...sh`                         | Run a shell script                 |
| `eval "$(floci aws env -o text)"` | Connect terminal to Floci          |
| `aws ec2`                         | EC2 & VPC CLI commands             |
| `create-vpc`                      | Create virtual private network     |
| `--cidr-block`                    | IP address range (`10.0.0.0/16`) |
| `create-subnet`                   | Split VPC into IP block            |
| `describe-vpcs`                   | Show VPC details                   |
| `delete-vpc`                      | Delete empty VPC                   |
| `--query` / `--output text`     | Extract one plain ID               |
