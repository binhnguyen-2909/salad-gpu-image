#!/bin/bash
set -e

# 1) Authorize SSH key passed via env
if [ -n "$SSH_PUBLIC_KEY" ]; then
    echo "$SSH_PUBLIC_KEY" > /root/.ssh/authorized_keys
    chmod 600 /root/.ssh/authorized_keys
fi

# 2) Configure git
[ -n "$GIT_USER_NAME"  ] && git config --global user.name  "$GIT_USER_NAME"
[ -n "$GIT_USER_EMAIL" ] && git config --global user.email "$GIT_USER_EMAIL"
git config --global init.defaultBranch main
git config --global pull.rebase false

# 3) Store GitHub PAT for HTTPS push (no key in image)
if [ -n "$GIT_TOKEN" ] && [ -n "$GIT_USER" ]; then
    git config --global credential.helper store
    echo "https://${GIT_USER}:${GIT_TOKEN}@github.com" > /root/.git-credentials
    chmod 600 /root/.git-credentials
fi

# 4) Optional: auto-clone a repo on first boot
if [ -n "$REPO_URL" ] && [ ! -d "/workspace/.git" ]; then
    git clone "$REPO_URL" /workspace || echo "clone failed (continuing)"
fi

# 5) Host keys + start sshd
ssh-keygen -A
exec /usr/sbin/sshd -D -e
