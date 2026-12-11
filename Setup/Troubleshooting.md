# Troubleshooting

## 1. Docker Socket Not Found (Cannot Start)

Error: `docker.sock: no such file or directory`

- Open **Docker Desktop** and wait for **Engine running**.
- Then run:

```sh
floci aws start --detach               # start local aws
floci aws wait --timeout 2m            # wait until ready
```

## 2. Pull Fails: `lookup registry-1.docker.io: no such host`

- Check DNS, restart Docker Desktop, or turn off VPN/proxy briefly.
- Test and pull manually:

```sh
nslookup registry-1.docker.io          # check dns lookup
docker pull floci/floci:latest         # pull image manually
```

## 3. Doctor Warns: `/var/run/docker.sock not found`

- In-process services (**IAM, S3, DynamoDB, SQS, SNS**) already work.
- For **EC2, Lambda, RDS, ECS, MSK**: Docker Desktop → **Settings → Advanced → Allow the default Docker socket to be used**, then:

```sh
floci aws restart                      # restart with docker socket
```

## 4. New Terminal Tab / Real AWS Safety

- `eval` only affects the current terminal tab. Run it in every new tab:

```sh
eval "$(floci aws env -o text)"        # connect new tab
echo "$AWS_ENDPOINT_URL"               # must print localhost url
```

## 5. Data Disappeared After Restart

- Data is in-memory by default (`stop` + `start` or `restart` clears it).
- Start with `--persist` to keep data:

```sh
floci aws start --persist ./floci-data --detach  # save data locally
```

## 6. Diagnostics

```sh
floci aws doctor -o json               # machine-readable health checks
floci aws status -o json               # container state & endpoint
floci aws logs --since 5m              # inspect recent server errors
```

## Parts & Flags Explained

| Part / Flag | Meaning |
| --- | --- |
| `nslookup` | Test DNS name resolution |
| `docker pull` | Download Docker image manually |
| `floci aws restart` | Recreate container with current settings |
| `--persist ./floci-data` | Keep state across restarts |
| `-o json` | Print structured JSON output |
| `--since 5m` | Show logs from last 5 minutes |
