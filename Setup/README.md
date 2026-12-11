# Setup Guide

Controls: [Start-Stop.md](Start-Stop.md) · Fixes: [Troubleshooting.md](Troubleshooting.md)

## 1. Docker Desktop

- Open **Docker Desktop** and wait for **Engine running**.
- For EC2, Lambda, RDS, ECS, and MSK: **Settings → Advanced → Allow the default Docker socket to be used**.

## 2. Install Floci

```sh
brew install floci-io/floci/floci      # install floci cli
floci --version                        # verify cli install
docker pull floci/floci:latest         # pull emulator image
```

## 3. Install AWS CLI

```sh
brew install awscli                    # install aws cli
aws --version                          # verify aws cli
```

## 4. Install Agent Skill (Optional)

```sh
npx -y skills add floci-io/floci-cli -a antigravity -y  # add floci skill
```

## 5. Start & Verify

```sh
floci aws start --detach               # start local aws
floci aws wait --timeout 2m            # wait until ready
eval "$(floci aws env -o text)"        # connect terminal
floci aws doctor                       # check environment
echo "$AWS_ENDPOINT_URL"               # verify local url
```

## 6. Open UI

Open `http://localhost:4566` → **Open Floci UI →**

## Parts & Flags Explained

| Part / Flag | Meaning |
| --- | --- |
| `brew install` | Install package with Homebrew |
| `docker pull` | Download container image locally |
| `npx -y skills add` | Install agent skill via npm |
| `-a antigravity -y` | Target Antigravity without prompts |
| `floci aws` | Target local AWS emulator |
| `start --detach` | Start container in background |
| `wait --timeout 2m` | Wait up to 2 minutes |
| `eval "$(floci aws env -o text)"` | Export local URL & test keys |
| `doctor` | Check Docker, port, and CLI |
| `echo "$AWS_ENDPOINT_URL"` | Show active AWS endpoint URL |
