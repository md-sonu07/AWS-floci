# VPC Commands

VPC commands live under `aws ec2`.

## 1. Setup

```sh
floci aws start --detach               # start floci
floci aws wait --timeout 2m            # wait until ready
eval "$(floci aws env -o text)"        # connect terminal
echo "$AWS_ENDPOINT_URL"               # verify local url
```

## 2. VPC

```sh
aws ec2 create-vpc --cidr-block 10.0.0.0/16                     # create vpc
aws ec2 create-tags --resources "$VPC_ID" --tags Key=Name,Value=learning-vpc  # add name tag
aws ec2 describe-vpcs                                           # list all vpcs
aws ec2 delete-vpc --vpc-id "$VPC_ID"                           # delete empty vpc
```

## 3. Subnets

```sh
aws ec2 create-subnet --vpc-id "$VPC_ID" --cidr-block 10.0.1.0/24  # create subnet
aws ec2 describe-subnets --filters "Name=vpc-id,Values=$VPC_ID"    # list vpc subnets
aws ec2 delete-subnet --subnet-id "$SUBNET_ID"                     # delete subnet
```

## 4. Internet Gateway & Routes

```sh
aws ec2 create-internet-gateway                                 # create igw
aws ec2 attach-internet-gateway --vpc-id "$VPC_ID" --internet-gateway-id "$IGW_ID"  # attach igw
aws ec2 create-route-table --vpc-id "$VPC_ID"                   # create route table
aws ec2 create-route --route-table-id "$RTB_ID" --destination-cidr-block 0.0.0.0/0 --gateway-id "$IGW_ID"  # add default route
aws ec2 associate-route-table --route-table-id "$RTB_ID" --subnet-id "$SUBNET_ID"  # link subnet
aws ec2 describe-route-tables --route-table-ids "$RTB_ID"       # inspect routes
```

## 5. Security Groups

```sh
aws ec2 create-security-group --group-name web-sg --description "Web" --vpc-id "$VPC_ID"  # create sg
aws ec2 authorize-security-group-ingress --group-id "$SG_ID" --protocol tcp --port 80 --cidr 0.0.0.0/0  # open port 80
aws ec2 describe-security-groups --group-ids "$SG_ID"           # inspect sg rules
aws ec2 delete-security-group --group-id "$SG_ID"               # delete sg
```

## 6. Delete

```sh
aws ec2 disassociate-route-table --association-id "$ASSOC_ID"   # unlink route table
aws ec2 delete-route-table --route-table-id "$RTB_ID"           # delete route table
aws ec2 detach-internet-gateway --internet-gateway-id "$IGW_ID" --vpc-id "$VPC_ID"  # detach igw
aws ec2 delete-internet-gateway --internet-gateway-id "$IGW_ID" # delete igw
```

## 7. Parts & Flags Explained

### Floci & Shell

| Part / Flag | Meaning |
| --- | --- |
| `floci aws` | Target local AWS emulator |
| `start --detach` | Start container in background |
| `wait --timeout 2m` | Wait up to 2 minutes |
| `eval "$(...)"` | Run printed `export` lines in shell |
| `env -o text` | Print env vars as plain text |
| `echo "$AWS_ENDPOINT_URL"` | Show active AWS endpoint URL |

### VPC Actions

| Action | Meaning |
| --- | --- |
| `create-vpc` / `delete-vpc` | Create / delete VPC |
| `create-subnet` / `delete-subnet` | Create / delete subnet |
| `create-internet-gateway` | Create internet gateway |
| `attach-internet-gateway` | Connect gateway to VPC |
| `create-route-table` | Create routing table |
| `create-route` | Add traffic route rule |
| `associate-route-table` | Link subnet to route table |
| `create-security-group` | Create virtual firewall |
| `authorize-security-group-ingress` | Allow inbound network traffic |

### Flags & Terms

| Flag / Term | Meaning |
| --- | --- |
| `--cidr-block` | IP address range |
| `0.0.0.0/0` | All IPv4 addresses |
| `--vpc-id` / `--subnet-id` | Resource ID (`vpc-...`, `subnet-...`) |
| `--protocol tcp --port 80` | TCP traffic on port 80 |
| `--filters` | Filter list results |
| `create-tags` | Attach `Key=Value` metadata |
