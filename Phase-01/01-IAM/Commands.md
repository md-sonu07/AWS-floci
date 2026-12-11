# IAM Commands

Example local account ID: `000000000000`.

## 1. Setup & Identity

```sh
floci aws start --detach               # start floci
floci aws wait --timeout 2m            # wait until ready
eval "$(floci aws env -o text)"        # connect terminal
echo "$AWS_ENDPOINT_URL"               # verify local url
aws sts get-caller-identity            # show active identity
```

## 2. Users

```sh
aws iam create-user --user-name dev-user                        # create user
aws iam list-users                                              # list all users
aws iam get-user --user-name dev-user                           # inspect one user
aws iam delete-user --user-name dev-user                        # delete user
```

## 3. Groups

```sh
aws iam create-group --group-name developers                    # create group
aws iam list-groups                                             # list all groups
aws iam add-user-to-group --group-name developers --user-name dev-user       # add user to group
aws iam remove-user-from-group --group-name developers --user-name dev-user  # remove user from group
aws iam get-group --group-name developers                       # show group and members
aws iam delete-group --group-name developers                    # delete empty group
```

## 4. Policies

```sh
aws iam create-policy --policy-name s3-read-only \
  --policy-document file://Policies/s3-read-only.json           # create policy
aws iam list-policies --scope Local                             # list custom policies
aws iam attach-group-policy --group-name developers \
  --policy-arn arn:aws:iam::000000000000:policy/s3-read-only    # attach policy to group
aws iam list-attached-group-policies --group-name developers    # list group policies
aws iam detach-group-policy --group-name developers \
  --policy-arn arn:aws:iam::000000000000:policy/s3-read-only    # detach policy from group
aws iam delete-policy --policy-arn arn:aws:iam::000000000000:policy/s3-read-only  # delete policy
```

## 5. Roles

```sh
aws iam create-role --role-name app-role \
  --assume-role-policy-document file://Policies/lambda-trust.json  # create role
aws iam list-roles                                              # list all roles
aws iam attach-role-policy --role-name app-role \
  --policy-arn arn:aws:iam::000000000000:policy/s3-read-only    # attach policy to role
aws iam list-attached-role-policies --role-name app-role        # list role policies
aws iam detach-role-policy --role-name app-role \
  --policy-arn arn:aws:iam::000000000000:policy/s3-read-only    # detach policy from role
aws iam delete-role --role-name app-role                        # delete role
```

## 6. Access Keys

```sh
aws iam create-access-key --user-name dev-user                  # create access key
aws iam list-access-keys --user-name dev-user                   # list user keys
aws iam delete-access-key --user-name dev-user --access-key-id AKIA...  # delete access key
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

### IAM & STS Actions

| Action | Meaning |
| --- | --- |
| `get-caller-identity` | Show active account and ARN |
| `create-user` / `delete-user` | Create / delete IAM user |
| `create-group` / `delete-group` | Create / delete IAM group |
| `add-user-to-group` | Put user inside group |
| `create-policy` / `delete-policy` | Create / delete JSON policy |
| `attach-group-policy` | Grant policy to a group |
| `create-role` / `delete-role` | Create / delete IAM role |
| `attach-role-policy` | Grant policy to a role |
| `create-access-key` | Generate CLI/SDK key pair |

### Flags & Concepts

| Flag / Term | Meaning |
| --- | --- |
| `ARN` | Unique AWS resource ID (`arn:aws:...`) |
| `Principal` | Who is allowed to assume role |
| `Effect` | `Allow` or `Deny` rule |
| `Action` | API operations (e.g., `s3:GetObject`) |
| `Resource` | Target resource ARN (or `*` for all) |
| `sts:AssumeRole` | Permission to temporarily use a role |
| `--scope Local` | Show only custom-created policies |
| `file://...` | Read JSON from local file |
