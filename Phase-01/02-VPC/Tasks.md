# Topic 02 Tasks: VPC

Do each task in order.

---

## Task 1: Connect Terminal & Open Folder

**What to do:** Point your terminal to local Floci and open the VPC folder.

**How to do:**

```sh
eval "$(floci aws env -o text)"             # connect terminal
echo "$AWS_ENDPOINT_URL"                    # verify local url
cd Phase-01/02-VPC      # open topic folder
```

**Check:** Prints `http://localhost.floci.io:4566` (or `http://localhost:4566`).

---

## Task 2: Create a VPC

**What to do:** Create a VPC with CIDR `10.0.0.0/16` and tag it `learning-vpc`.

**How to do:**

```sh
VPC_ID=$(aws ec2 create-vpc --cidr-block 10.0.0.0/16 --query 'Vpc.VpcId' --output text)  # create vpc
aws ec2 create-tags --resources "$VPC_ID" --tags Key=Name,Value=learning-vpc             # tag vpc
```

**Check:**

```sh
aws ec2 describe-vpcs --vpc-ids "$VPC_ID"   # inspect vpc
```

---

## Task 3: Create Public & Private Subnets

**What to do:** Create a public subnet (`10.0.1.0/24`) and a private subnet (`10.0.2.0/24`).

**How to do:**

```sh
PUB_SUBNET_ID=$(aws ec2 create-subnet --vpc-id "$VPC_ID" --cidr-block 10.0.1.0/24 --query 'Subnet.SubnetId' --output text)   # public subnet
PRIV_SUBNET_ID=$(aws ec2 create-subnet --vpc-id "$VPC_ID" --cidr-block 10.0.2.0/24 --query 'Subnet.SubnetId' --output text)  # private subnet
```

**Check:**

```sh
aws ec2 describe-subnets --filters "Name=vpc-id,Values=$VPC_ID"  # list vpc subnets
```

---

## Task 4: Add Internet Gateway & Route Table

**What to do:** Attach an IGW to the VPC, add a `0.0.0.0/0` route, and link the public subnet.

**How to do:**

```sh
IGW_ID=$(aws ec2 create-internet-gateway --query 'InternetGateway.InternetGatewayId' --output text)  # create igw
aws ec2 attach-internet-gateway --vpc-id "$VPC_ID" --internet-gateway-id "$IGW_ID"                   # attach igw
RTB_ID=$(aws ec2 create-route-table --vpc-id "$VPC_ID" --query 'RouteTable.RouteTableId' --output text)  # create route table
aws ec2 create-route --route-table-id "$RTB_ID" --destination-cidr-block 0.0.0.0/0 --gateway-id "$IGW_ID"  # allow internet
ASSOC_ID=$(aws ec2 associate-route-table --route-table-id "$RTB_ID" --subnet-id "$PUB_SUBNET_ID" --query 'AssociationId' --output text)  # link subnet
```

**Check:**

```sh
aws ec2 describe-route-tables --route-table-ids "$RTB_ID"  # inspect routes
```

---

## Task 5: Create Security Group

**What to do:** Create `web-sg` and allow HTTP (`80`) and SSH (`22`).

**How to do:**

```sh
SG_ID=$(aws ec2 create-security-group --group-name web-sg --description "Web access" --vpc-id "$VPC_ID" --query 'GroupId' --output text)  # create sg
aws ec2 authorize-security-group-ingress --group-id "$SG_ID" --protocol tcp --port 80 --cidr 0.0.0.0/0   # allow http
aws ec2 authorize-security-group-ingress --group-id "$SG_ID" --protocol tcp --port 22 --cidr 0.0.0.0/0   # allow ssh
```

**Check:**

```sh
aws ec2 describe-security-groups --group-ids "$SG_ID"  # inspect rules
```

---

## Task 6: Delete in Reverse Order

**What to do:** Remove dependencies from inside out before deleting the VPC.

**How to do:**

```sh
aws ec2 delete-security-group --group-id "$SG_ID"                                      # delete sg
aws ec2 disassociate-route-table --association-id "$ASSOC_ID"                          # unlink subnet
aws ec2 delete-route-table --route-table-id "$RTB_ID"                                  # delete route table
aws ec2 detach-internet-gateway --internet-gateway-id "$IGW_ID" --vpc-id "$VPC_ID"     # detach igw
aws ec2 delete-internet-gateway --internet-gateway-id "$IGW_ID"                        # delete igw
aws ec2 delete-subnet --subnet-id "$PUB_SUBNET_ID"                                     # delete public subnet
aws ec2 delete-subnet --subnet-id "$PRIV_SUBNET_ID"                                    # delete private subnet
aws ec2 delete-vpc --vpc-id "$VPC_ID"                                                  # delete vpc
```

**Check:**

```sh
aws ec2 describe-vpcs                      # confirm vpc gone
```

---

## Parts & Flags Explained

| Part / Flag                          | Meaning                       |
| ------------------------------------ | ----------------------------- |
| `eval "$(floci aws env -o text)"`  | Connect terminal to Floci     |
| `--cidr-block 10.0.0.0/16`         | IP range for VPC              |
| `0.0.0.0/0`                        | All IPv4 addresses (internet) |
| `--filters`                        | Filter describe output        |
| `create-internet-gateway`          | Create public network gateway |
| `create-route-table`               | Create routing rules table    |
| `associate-route-table`            | Attach route table to subnet  |
| `authorize-security-group-ingress` | Open inbound firewall port    |
| `--protocol tcp --port 80`         | Allow TCP port 80 (HTTP)      |
| `--query` / `--output text`      | Extract one plain ID          |
