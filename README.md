# BIT operating systems lab

The users lab is available on both main and 03-users-Yoad-is-a-star.

## Open the site

1. Open the existing GitHub Codespace for this repository.
2. Wait for container setup and the BIT startup command to finish.
3. In the Ports tab, open port 8080 in the browser using its HTTPS address.
4. Stop at the login screen for Lab 4, Part 5, Step 3.

A new Codespace has a new site URL. Use the address shown in its Ports tab.

The container installs the lab prerequisites on creation. On subsequent starts,
site/ensure_started.sh checks the lab installation and starts the server in the background.
If a container was created before .devcontainer was added, rebuild it once to apply the configuration.

Manual startup, if needed:

```bash
bash site/ensure_started.sh
```

Demo logins from the assignment: admin/admin, dana/dana, yossi/yossi, noa/noa.
The three personal student accounts have not been created.

The app code is based on onolaifer-bit/bit-infra, branch 03-users-v2,
commit d96c2e3ece4c412376b45c69d793d3984da20bc7.
site/lab_users.json supplies the missing demo-user configuration.

Running `python3 -u site/server.py` while the BIT server is already active now prints the existing site URL and exits successfully, without starting a duplicate server. A different application occupying the port is reported separately.
