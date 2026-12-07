# Case Study 01 — Diagnosing Linux Directory Access Problems

## Linux System Administrator Apprenticeship

**Environment:** Rocky Linux 9, Vagrant/VirtualBox
**Server:** admin01
**Topic:** Users, groups, directory permissions and troubleshooting

### 1. Problem

A user named `alice` required access to the shared project directory `/srv/projects`.

An initial access test failed with:

```text
ls: cannot open directory '/srv/projects': Permission denied
```

### 2. Investigation

The following commands were used to investigate the problem:

```bash
id alice
getent group developers
ls -ld /srv/projects
sudo -u alice ls /srv/projects
```

The directory was configured with:

```text
drwxr-x--- root developers /srv/projects
```

Its numeric permissions were `750`.

The user `alice` initially belonged only to her primary group, `alice`.

### 3. Root Cause

Alice was not a member of the `developers` group.

Consequently, Linux applied the permissions for *Others* (`---`), preventing her from accessing the directory.

### 4. Corrective Action

Alice was added to the appropriate supplementary group:

```bash
sudo usermod -aG developers alice
```

Her updated membership was verified:

```bash
id alice
```

The result included:

```text
groups=1001(alice),1002(developers)
```

### 5. Verification

The original access test was repeated:

```bash
sudo -u alice ls -la /srv/projects
echo $?
```

The directory listing succeeded and the exit status was `0`.

**Result: Resolved.**

### 6. Lessons Learned

- File and directory permissions must be considered separately.
- Directory execute permission is required for traversal.
- Group membership determines which permission category applies.
- `usermod -aG` preserves existing supplementary group memberships.
- Access problems should be investigated before changing permissions.
- Setting permissions to `777` is not an appropriate default troubleshooting solution.
- Every corrective action should be verified by repeating the original test.

### 7. Outcome

Successfully diagnosed and resolved a Linux directory access problem through group membership management, without weakening the directory's existing permissions.
