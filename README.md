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

- **01-s3:** [README](lessons/01-s3/README.md) · [tasks.md](lessons/01-s3/tasks.md) · [commands.md](lessons/01-s3/commands.md)
- **02-dynamodb:** planned
- **03-sqs-sns:** planned
- **04-lambda:** planned

## Parts & Flags Explained

| Part / Flag | Meaning |
| --- | --- |
| `floci aws` | Target local AWS emulator |
| `start` | Start emulator container |
| `--detach` | Run container in background |
| `wait` | Pause until ready |
| `--timeout 2m` | Stop waiting after 2 minutes |
| `eval "$(...)"` | Run printed `export` lines in shell |
| `env -o text` | Print env vars as plain text |
| `echo "$AWS_ENDPOINT_URL"` | Show active AWS endpoint URL |
| `status` | Show container health and version |
| `logs` | Show emulator server logs |
| `--tail 50` | Show last 50 log lines |
| `reset` | Delete all data, keep container running |
| `stop` | Stop emulator container |
| `--remove` | Also delete stopped container |
| `--persist ./floci-data` | Save data to local folder |
