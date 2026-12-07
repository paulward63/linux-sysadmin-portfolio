# Linux Users, Groups and Permissions

## Linux System Administrator Apprenticeship

### Objective

Understand how Linux controls access to files,
directories and system resources through user
accounts, group membership, ownership and permissions.

### Training Environment

- Ubuntu Linux host
- Rocky Linux 9 virtual machines
- Bash command-line exercises

## 1. Understanding Linux File Permissions

Linux uses ownership and permission settings to
control access to files and directories.

Every file has:
- An owning user
- An owning group
- Permissions for the owner
- Permissions for the group
- Permissions for other users

### Examining Permissions

The command:

    ls -l

Displays a detailed listing including permissions,
ownership, file size and modification time.

Example:

    -rwxr-xr-- 1 paul developers 1024 Dec 7 script.sh

### Understanding the Permission String

    - rwx r-x r--
    |  |   |   |
    |  |   |   +-- Others: read only
    |  |   +------ Group: read and execute
    |  +---------- Owner: read, write and execute
    +------------- Regular file

The permission characters mean:

- r = Read
- w = Write
- x = Execute
- - = Permission not granted

The first character identifies the file type.

For example:
- - indicates a regular file
- d indicates a directory
- l indicates a symbolic link

### Practical Experience

During my Linux administration training, I used
ls -l to examine file ownership and permissions.

I practised interpreting permission strings and
identifying which users could read, modify or
execute particular files.

## 2. Numeric Permissions and chmod

Linux permissions can be represented numerically
using the following values:

- Read (r) = 4
- Write (w) = 2
- Execute (x) = 1

The values are added together for each permission
category: owner, group and others.

### Examples

| Mode | Owner | Group | Others |
|------|-------|-------|--------|
| 755 | rwx | r-x | r-x |
| 750 | rwx | r-x | --- |
| 744 | rwx | r-- | r-- |
| 640 | rw- | r-- | --- |
| 600 | rw- | --- | --- |

### Practical Application

During my Linux administration training, I
practised changing file permissions using chmod.

I learned how numeric permissions determine
which users can read, modify or execute files.

I also investigated how permissions affect
access to files and directories.

## 3. Directory Permissions

Linux directory permissions differ from file permissions.

### Directory Permission Meanings

| Permission | Meaning |
|------------|---------|
| r | List directory entries |
| w | Create, delete or rename entries, normally with x |
| x | Traverse the directory and access known entries |

### Practical Example

Consider a directory with these permissions:

    drwxr----- root developers projects

The owner has full access.

Members of the developers group have read permission,
but cannot traverse the directory because they lack
execute permission.

Other users have no access.

### What I Learned

- Directory execute permission controls traversal.
- Read permission allows directory entries to be listed.
- Write permission, normally combined with execute,
  allows directory entries to be modified.
- File permissions and directory permissions must
  both be considered when troubleshooting access.
- Access to a nested file also depends on execute
  permission on its parent directories.

## 4. File Ownership and Groups

Every Linux file and directory has an owning
user and an owning group.

### Essential Commands

| Command | Purpose |
|---------|---------|
| ls -l | Examine file ownership |
| whoami | Display current username |
| id | Display user and group identifiers |
| groups | Display group memberships |
| chown user file | Change file owner |
| chgrp group file | Change owning group |
| chown user:group file | Change owner and group |

### Practical Application

During my Linux administration training, I
investigated how file ownership and group
membership affect access to files.

I practised interpreting ownership information
and troubleshooting permission-denied errors.

### What I Learned

- Each file has an owning user and group.
- Permissions are evaluated according to the
  applicable ownership and access rules.
- Changing ownership generally requires
  administrative privileges.
- Group membership can provide shared access
  without granting permissions to everyone.
