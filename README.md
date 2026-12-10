# AWS Floci

## Daily Commands

```sh
floci aws start --detach               # start floci
floci aws wait --timeout 2m            # wait until ready
eval "$(floci aws env -o text)"        # connect terminal
echo "$AWS_ENDPOINT_URL"               # check local url
floci aws status                       # check status
floci aws logs --tail 50               # view logs
floci aws reset                        # clear all data
floci aws stop --remove                # stop floci
```

- UI: `http://localhost:4566`
- Keep data: `floci aws start --persist ./floci-data`
- New tab: run `eval "$(floci aws env -o text)"` again

## Lessons

- **01 S3 Basics:** [README](lessons/01-s3-basics/README.md) · [s3-commands.md](lessons/01-s3-basics/s3-commands.md)
- **02 DynamoDB:** planned
- **03 SQS & SNS:** planned
- **04 Lambda:** planned
