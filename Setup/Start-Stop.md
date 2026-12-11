# Floci Start, Stop & Options

## 1. Start

```sh
floci aws start --detach                         # start in background
floci aws wait --timeout 2m                      # wait until ready
floci aws start --persist ./floci-data --detach  # keep data across restarts
floci aws start --port 4567 --detach             # use custom host port
floci aws start --bind 127.0.0.1 --detach        # bind localhost only
floci aws start --pull always --detach           # pull newest image first
```

## 2. Connect Terminal

```sh
eval "$(floci aws env -o text)"                  # connect current tab
echo "$AWS_ENDPOINT_URL"                         # verify local url
eval "$(floci aws env -o text --region eu-west-1)"  # use custom region
```

## 3. Status, Services & Logs

```sh
floci aws status                                 # check health & version
floci aws services                               # list enabled services
floci aws logs --tail 50                         # view last 50 log lines
floci aws logs --since 5m                        # view logs from last 5m
floci aws doctor                                 # run environment checks
floci aws version                                # show cli & server version
```

## 4. Reset, Restart & Stop

```sh
floci aws reset                                  # clear all data, keep running
floci aws restart                                # recreate container (loses memory state)
floci aws stop                                   # stop container
floci aws stop --remove                          # stop and remove container
```

## 5. Update Floci

```sh
brew upgrade floci                               # update floci cli
docker pull floci/floci:latest                   # update emulator image
```

## 6. Other Clouds (Optional)

```sh
floci gcp start --detach                         # start gcp emulator (4588)
floci az start --detach                          # start azure emulator (4577)
floci oci start --detach                         # start oci emulator (4599)
```

## Parts & Flags Explained

| Part / Flag | Meaning |
| --- | --- |
| `--detach` | Run container in background |
| `--persist ./floci-data` | Save state to local folder |
| `--port 4567` | Expose emulator on custom port |
| `--bind 127.0.0.1` | Listen on loopback only |
| `--pull always` | Always pull latest image |
| `--region eu-west-1` | Override default `us-east-1` |
| `reset` | Wipe resources without stopping |
| `restart` | Recreate container cleanly |
| `stop --remove` | Stop and delete container |
| `gcp` / `az` / `oci` | GCP / Azure / OCI emulators |
