# Lesson 01: S3 Basics

All commands: [s3-commands.md](s3-commands.md)

## Terms

- **Bucket:** folder for files (`s3://learning-s3-bucket`)
- **Object:** stored file
- **Key:** file path inside bucket (`backup/hello.txt`)

## Run Scripts

```sh
./lessons/01-s3-basics/scripts/01-create-bucket.sh    # create bucket
./lessons/01-s3-basics/scripts/02-upload-files.sh     # upload & sync
./lessons/01-s3-basics/scripts/03-list-and-read.sh    # list, read, download
./lessons/01-s3-basics/scripts/04-cleanup.sh          # delete bucket
./lessons/01-s3-basics/scripts/run-all.sh             # run steps 1-3
```

## Quick Practice

```sh
eval "$(floci aws env -o text)"                                 # connect terminal
cd lessons/01-s3-basics                                         # open lesson folder
aws s3 mb s3://learning-s3-bucket                               # create bucket
aws s3 cp sample-files/hello.txt s3://learning-s3-bucket/       # upload file
aws s3 sync sample-files/ s3://learning-s3-bucket/backup/       # sync folder
aws s3 ls s3://learning-s3-bucket/ --recursive                  # list all files
aws s3 cp s3://learning-s3-bucket/hello.txt -                   # read file
aws s3 cp s3://learning-s3-bucket/hello.txt downloads/hello.txt # download file
aws s3 rb s3://learning-s3-bucket --force                       # delete bucket
```

## UI

Open `http://localhost:4566` → **Storage**

## Parts & Flags Explained

| Part / Flag | Meaning |
| --- | --- |
| `./...sh` | Run a shell script |
| `eval "$(floci aws env -o text)"` | Connect terminal to Floci |
| `cd` | Change local folder |
| `aws s3 mb` | Create bucket (**m**ake **b**ucket) |
| `aws s3 cp` | Upload, download, or copy file |
| `aws s3 sync` | Upload only new or changed files |
| `aws s3 ls` | List buckets or files |
| `--recursive` | Include all nested files/folders |
| `-` | Print output to terminal |
| `aws s3 rb` | Delete bucket (**r**emove **b**ucket) |
| `--force` | Delete bucket even if not empty |
