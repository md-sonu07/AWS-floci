# Lesson 01 Tasks: IAM

Do each task in order.

---

## Task 1: Connect Terminal & Check Identity

**What to do:** Point your terminal to local Floci, open the lesson folder, and check your identity.

**How to do:**

```sh
eval "$(floci aws env -o text)"        # connect terminal
echo "$AWS_ENDPOINT_URL"               # verify local url
cd Phase-01/01-IAM                      # open lesson folder
aws sts get-caller-identity            # show active account
```

**Check:** Endpoint is `http://localhost.floci.io:4566` and `Account` is `000000000000`.

---

## Task 2: Create User & Group

**What to do:** Create `dev-user`, create `developers` group, and add the user to it.

**How to do:**

```sh
aws iam create-user --user-name dev-user                        # create user
aws iam create-group --group-name developers                    # create group
aws iam add-user-to-group --group-name developers --user-name dev-user  # add user to group
```

**Check:**

```sh
aws iam list-users                     # list users
aws iam list-groups                    # list groups
```

---

## Task 3: Create & Attach Policy

**What to do:** Create `s3-read-only` policy from `Policies/` and attach it to `developers`.

**How to do:**

```sh
aws iam create-policy \
  --policy-name s3-read-only \
  --policy-document file://Policies/s3-read-only.json           # create policy

aws iam attach-group-policy \
  --group-name developers \
  --policy-arn arn:aws:iam::000000000000:policy/s3-read-only    # attach to group
```

**Check:**

```sh
aws iam list-attached-group-policies --group-name developers    # list group policies
```

---

## Task 4: Create a Role & Attach Policy

**What to do:** Create `app-role` for Lambda and attach `s3-read-only` to it.

**How to do:**

```sh
aws iam create-role \
  --role-name app-role \
  --assume-role-policy-document file://Policies/lambda-trust.json  # create role

aws iam attach-role-policy \
  --role-name app-role \
  --policy-arn arn:aws:iam::000000000000:policy/s3-read-only    # attach to role
```

**Check:**

```sh
aws iam list-roles                     # list roles
```

---

## Task 5: Create Access Key for User

**What to do:** Generate an access key for `dev-user`.

**How to do:**

```sh
aws iam create-access-key --user-name dev-user                  # create access key
```

**Check:**

```sh
aws iam list-access-keys --user-name dev-user                   # list user keys
```

---

## Task 6: Clean Up IAM Resources (Right Order)

**What to do:** Detach and remove dependencies before deleting users, groups, roles, and policies.

**How to do:**

```sh
KEY_ID=$(aws iam list-access-keys --user-name dev-user --query 'AccessKeyMetadata[0].AccessKeyId' --output text)  # get key id
aws iam delete-access-key --user-name dev-user --access-key-id "$KEY_ID"  # delete access key
aws iam remove-user-from-group --group-name developers --user-name dev-user  # remove from group
aws iam delete-user --user-name dev-user                        # delete user
aws iam detach-group-policy --group-name developers --policy-arn arn:aws:iam::000000000000:policy/s3-read-only  # detach group policy
aws iam delete-group --group-name developers                    # delete group
aws iam detach-role-policy --role-name app-role --policy-arn arn:aws:iam::000000000000:policy/s3-read-only  # detach role policy
aws iam delete-role --role-name app-role                        # delete role
aws iam delete-policy --policy-arn arn:aws:iam::000000000000:policy/s3-read-only  # delete policy
```

**Check:**

```sh
aws iam list-users                     # confirm empty
aws iam list-roles                     # confirm empty
```

---

## Parts & Flags Explained

| Part / Flag                         | Meaning                              |
| ----------------------------------- | ------------------------------------ |
| `eval "$(floci aws env -o text)"` | Connect terminal to Floci            |
| `echo "$AWS_ENDPOINT_URL"`        | Show active AWS endpoint URL         |
| `cd`                              | Change local folder                  |
| `aws sts get-caller-identity`     | Show account ID and identity         |
| `--user-name`                     | Target IAM user name                 |
| `--group-name`                    | Target IAM group name                |
| `--policy-name`                   | New IAM policy name                  |
| `--policy-document file://...`    | Read policy JSON from file           |
| `--policy-arn`                    | Unique AWS resource ID (`arn:...`) |
| `--role-name`                     | Target IAM role name                 |
| `--assume-role-policy-document`   | Trust policy (who can use role)      |
| `--query` / `--output text`     | Extract one plain value from JSON    |
