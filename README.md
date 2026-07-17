# Public stuff

This is my public stuff such as kickstart scripts and public keys.

The shot command below gets you started (which perhaps a short delay from cacheing if you are actually editting this):

```bash
wget cutt.ly/RCPrunme
```
  
or, more verbosely,

```bash
wget https://raw.githubusercontent.com/rcpaffenroth/public_bootstrap/master/RUNME.sh
```

## lxc example

```bash 
lxc rm --force test
lxc launch images:ubuntu/24.04 test
lxc exec test -- bash -c "wget https://raw.githubusercontent.com/rcpaffenroth/public_bootstrap/master/RUNME.sh -O - | bash"
```

## mise

```bash
curl https://mise.run/bash | sh
source ~/.bashrc
```

## github

```bash
echo (cat ~/.rcp/github-token) | gh auth login -p https -h github.com --with-token
gh auth setup-git
 ```

## claude

```bash
curl -fsSL https://claude.ai/install.sh | bash
scp gui:.claude.json .

export CLAUDE_CODE_OAUTH_TOKEN $(cat ~/.rcp/claude_wpi_token)
claude
```
