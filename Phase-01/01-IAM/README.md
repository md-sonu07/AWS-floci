# Lesson 01: IAM

Tasks: [Tasks.md](Tasks.md) · All commands: [Commands.md](Commands.md)

## Folders

- `Policies/` — JSON policy files
- `Scripts/` — runnable step scripts

## Terms

- **Group:** collection of users (`developers`)
- **Policy:** JSON permission rules (`s3-read-only`)
- **Role:** temporary identity for services (`app-role`)

## Run Scripts

```sh
./Phase-01/01-IAM/Scripts/01-create-user.sh     # create user and group
./Phase-01/01-IAM/Scripts/02-create-policy.sh   # create and attach policy
./Phase-01/01-IAM/Scripts/03-create-role.sh     # create and attach role
./Phase-01/01-IAM/Scripts/04-inspect-iam.sh     # list users, groups, roles
./Phase-01/01-IAM/Scripts/05-delete-iam.sh      # delete all iam resources
./Phase-01/01-IAM/Scripts/run-all.sh            # run steps 1-4
```

## Quick Practice

```sh
eval "$(floci aws env -o text)"                                 # connect terminal
cd Phase-01/01-IAM                                               # open lesson folder
aws sts get-caller-identity                                     # check current identity
aws iam create-user --user-name dev-user                        # create user
aws iam create-group --group-name developers                    # create group
aws iam add-user-to-group --group-name developers --user-name dev-user  # add user to group
aws iam list-users                                              # list users
```

## UI

Open `http://localhost:4566` → **IAM**

## Parts & Flags Explained

| Part / Flag                         | Meaning                         |
| ----------------------------------- | ------------------------------- |
| `./...sh`                         | Run a shell script              |
| `eval "$(floci aws env -o text)"` | Connect terminal to Floci       |
| `aws iam`                         | IAM CLI commands                |
| `aws sts`                         | Security Token Service commands |
| `get-caller-identity`             | Show active account and user    |
| `create-user`                     | Create a new IAM user           |
| `create-group`                    | Create a new IAM group          |
| `add-user-to-group`               | Put a user inside group         |
| `list-users`                      | List all IAM users              |
