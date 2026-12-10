# Lesson 01: S3

Tasks: [tasks.md](tasks.md) · All commands: [commands.md](commands.md)

## Folders

- `upload/` — files to upload
- `download/` — downloaded files
- `scripts/` — runnable step scripts

## Terms

- **Bucket:** folder for files (`s3://learning-s3-bucket`)
- **Object:** stored file
- **Key:** file path inside bucket (`backup/hello.txt`)

## Run Scripts

```sh
./lessons/01-s3/scripts/01-create-bucket.sh     # create bucket
./lessons/01-s3/scripts/02-upload-files.sh      # upload & sync
./lessons/01-s3/scripts/03-download-files.sh    # list, read, download
./lessons/01-s3/scripts/04-delete-bucket.sh     # delete bucket
./lessons/01-s3/scripts/run-all.sh              # run steps 1-3
```

## Quick Practice

```sh
eval "$(floci aws env -o text)"                                 # connect terminal
cd lessons/01-s3                                                # open lesson folder
aws s3 mb s3://learning-s3-bucket                               # create bucket
aws s3 cp upload/hello.txt s3://learning-s3-bucket/              # upload file
aws s3 sync upload/ s3://learning-s3-bucket/backup/             # sync folder
aws s3 ls s3://learning-s3-bucket/ --recursive                  # list all files
aws s3 cp s3://learning-s3-bucket/hello.txt -                   # read file
aws s3 cp s3://learning-s3-bucket/hello.txt download/hello.txt  # download file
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
