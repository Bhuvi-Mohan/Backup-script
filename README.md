# Task 2 — Backup Script Documentation

This Markdown file documents the work completed in **Task 2**, where a shell script was created to automate directory backups using timestamped archives and cleanup of old backup files.

---

## 📌 1. Task Objective

The purpose of this task was to:

1. **Compress and date-stamp** a specific directory.
2. **Move the compressed archive** to a defined backup location.
3. **Automatically remove backup archives** that are more than **10 days old**.

This ensures safe storage of project files while preventing the backup folder from becoming too large over time.

---

## 📁 2. Directory Used for Backup

In this task, the directory compressed was:

**Task 1: Credit Card Default Analysis** — containing:

* Notebook file

This folder was archived and backed up using the script.

---

## 📝 3. High-Level Workflow

The backup script performs the following steps:

1. **Define**:

   * Source directory (the folder to be backed up)
   * Backup directory (where archives should be stored)

2. **Create a timestamped archive** using:

   ```bash
   tar -czf project_backup_YYYYMMDD_HHMMSS.tar.gz source_directory
   ```

3. **Move the archive** to the backup directory.

4. **Delete archives older than 10 days** using the `find` command:

   ```bash
   find /path/to/backup/folder -type f -mtime +10 -exec rm {} \;
   ```

---

## 📦 4. Type of Compression

The archive is created in the format:

**`.tar.gz`** → a compressed tarball created using gzip.

This is efficient for:

* Reducing disk space
* Archiving large folders
* Maintaining directory structure

---

## 🧹 5. Automatic Cleanup

Automated cleanup ensures:

* Only recent backups (last 10 days) are kept
* Storage usage remains optimized

This is handled through the UNIX `find` command with the `-mtime` parameter.

---

## 🚀 6. Script Execution

The backup script can be executed directly using:

```bash
bash backup.sh
```

Or made executable:

```bash
chmod +x backup.sh
./backup.sh
```

---

## 🎯 7. Task Status

Task 2 is **successfully completed**:

* Backup script written
* Task 1 folder compressed
* Archive successfully moved
* Cleanup functionality confirmed


