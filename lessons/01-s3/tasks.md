# Lesson 01 Tasks: S3

Do each task in order.

---

## Task 1: Connect Terminal to Floci

**What to do:** Point your terminal to local Floci and open the lesson folder.

**How to do:**

```sh
eval "$(floci aws env -o text)"        # connect terminal
echo "$AWS_ENDPOINT_URL"               # verify local url
cd lessons/01-s3                       # open lesson folder
```

**Check:** Prints `http://localhost.floci.io:4566` (or `http://localhost:4566`).

---

## Task 2: Create a Bucket

**What to do:** Create `learning-s3-bucket` in local S3.

**How to do:**

```sh
aws s3 mb s3://learning-s3-bucket      # create bucket
```

**Check:**

```sh
aws s3 ls                              # list buckets
```

Also visible in `http://localhost:4566` → **Storage**.

---

## Task 3: Upload Files

**What to do:** Upload `hello.txt` and `user.json` from `upload/`.

**How to do:**

```sh
aws s3 cp upload/hello.txt s3://learning-s3-bucket/hello.txt    # upload text file
aws s3 cp upload/user.json s3://learning-s3-bucket/user.json    # upload json file
```

**Check:**

```sh
aws s3 ls s3://learning-s3-bucket/     # list bucket root
```

---

## Task 4: Sync Entire `upload/` Folder

**What to do:** Upload the whole `upload/` folder into `backup/`.

**How to do:**

```sh
aws s3 sync upload/ s3://learning-s3-bucket/backup/             # sync folder
```

**Check:**

```sh
aws s3 ls s3://learning-s3-bucket/ --recursive --human-readable # list all files
```

---

## Task 5: Read & Download to `download/`

**What to do:** Read `hello.txt` in terminal, then download files into `download/`.

**How to do:**

```sh
aws s3 cp s3://learning-s3-bucket/hello.txt -                   # read file content
aws s3 cp s3://learning-s3-bucket/hello.txt download/hello.txt  # download text file
aws s3 cp s3://learning-s3-bucket/user.json download/user.json  # download json file
```

**Check:**

```sh
ls download/                           # list downloaded files
```

---

## Task 6: Delete File & Remove Bucket

**What to do:** Delete one file, then delete the bucket.

**How to do:**

```sh
aws s3 rm s3://learning-s3-bucket/hello.txt                     # delete one file
aws s3 rb s3://learning-s3-bucket --force                       # delete bucket and files
```

**Check:**

```sh
aws s3 ls                              # confirm bucket gone
```

---

## Parts & Flags Explained

| Part / Flag                         | Meaning                                           |
| ----------------------------------- | ------------------------------------------------- |
| `eval "$(floci aws env -o text)"` | Connect terminal to Floci                         |
| `echo "$AWS_ENDPOINT_URL"`        | Show active AWS endpoint URL                      |
| `cd`                              | Change local folder                               |
| `aws s3 mb`                       | Create bucket (**m**ake **b**ucket)   |
| `aws s3 cp`                       | Upload, download, or copy file                    |
| `aws s3 sync`                     | Upload only new or changed files                  |
| `aws s3 ls`                       | List buckets or files                             |
| `--recursive`                     | Include all nested files/folders                  |
| `--human-readable`                | Show sizes as KB / MB / GB                        |
| `-`                               | Print output to terminal                          |
| `aws s3 rm`                       | Delete file (**r**e**m**ove)          |
| `aws s3 rb`                       | Delete bucket (**r**emove **b**ucket) |
| `--force`                         | Delete bucket even if not empty                   |
