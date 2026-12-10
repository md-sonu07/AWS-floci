# S3 Commands

Example bucket: `learning-s3-bucket` (or use `test-bucket`).

## 1. Setup

```sh
floci aws start --detach               # start floci
floci aws wait --timeout 2m            # wait until ready
eval "$(floci aws env -o text)"        # connect terminal
echo "$AWS_ENDPOINT_URL"               # verify local url
```

## 2. Buckets

```sh
aws s3 mb s3://learning-s3-bucket                     # create bucket
aws s3 ls                                             # list buckets
aws s3api head-bucket --bucket learning-s3-bucket     # check bucket exists
aws s3 rb s3://learning-s3-bucket                     # delete empty bucket
aws s3 rb s3://learning-s3-bucket --force             # delete bucket and files
```

## 3. Upload

```sh
aws s3 cp sample-files/hello.txt s3://learning-s3-bucket/hello.txt              # upload one file
aws s3 cp sample-files/hello.txt s3://learning-s3-bucket/docs/greeting.txt      # upload and rename
echo "hi" | aws s3 cp - s3://learning-s3-bucket/quick.txt                       # upload from stdin
aws s3 cp sample-files/ s3://learning-s3-bucket/backup/ --recursive             # upload folder (all)
aws s3 sync sample-files/ s3://learning-s3-bucket/backup/                       # sync changed files
aws s3 sync sample-files/ s3://learning-s3-bucket/backup/ --dryrun              # preview sync
aws s3 sync sample-files/ s3://learning-s3-bucket/backup/ --delete              # mirror folder
```

## 4. List & Info

```sh
aws s3 ls s3://learning-s3-bucket/                                              # list root
aws s3 ls s3://learning-s3-bucket/backup/                                       # list folder
aws s3 ls s3://learning-s3-bucket/ --recursive --human-readable                 # list all sizes
aws s3api head-object --bucket learning-s3-bucket --key hello.txt               # get file metadata
```

## 5. Read & Download

```sh
aws s3 cp s3://learning-s3-bucket/hello.txt -                                   # print file content
aws s3 cp s3://learning-s3-bucket/hello.txt downloads/hello.txt                 # download one file
aws s3 cp s3://learning-s3-bucket/backup/ downloads/backup/ --recursive         # download folder
aws s3 sync s3://learning-s3-bucket/backup/ downloads/backup/                   # sync folder down
```

## 6. Copy & Move

```sh
aws s3 cp s3://learning-s3-bucket/hello.txt s3://learning-s3-bucket/copy.txt    # copy inside bucket
aws s3 mv s3://learning-s3-bucket/copy.txt s3://learning-s3-bucket/old/hi.txt   # rename or move
aws s3 mv s3://learning-s3-bucket/hello.txt s3://other-bucket/hello.txt         # move across buckets
aws s3 mv s3://learning-s3-bucket/old/ s3://learning-s3-bucket/new/ --recursive # move folder
```

## 7. Delete

```sh
aws s3 rm s3://learning-s3-bucket/hello.txt                                     # delete one file
aws s3 rm s3://learning-s3-bucket/backup/ --recursive --dryrun                  # preview folder delete
aws s3 rm s3://learning-s3-bucket/backup/ --recursive                           # delete folder
```

## 8. Extra

```sh
aws s3 presign s3://learning-s3-bucket/hello.txt --expires-in 3600              # temp download link
aws s3api put-bucket-versioning --bucket learning-s3-bucket --versioning-configuration Status=Enabled  # enable versioning
aws s3api get-bucket-versioning --bucket learning-s3-bucket                      # check versioning
```

## Rule

No `aws s3 cd`. Always use `s3://bucket-name/`.
