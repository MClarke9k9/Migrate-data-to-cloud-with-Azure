# Upload Files Using Azure CLI Instead of AzCopy

## Login to Azure

```bash
az login
```

---

# Upload Files to Blob Storage Using Azure CLI

## Upload a Single File

```bash
az storage blob upload \
  --account-name <storage-account-name> \
  --container-name democontainer \
  --name samplefile.txt \
  --file /path/to/samplefile.txt \
  --auth-mode login
```

Example:

```bash
az storage blob upload \
  --account-name storagemarkabc123 \
  --container-name democontainer \
  --name notes.txt \
  --file ~/Documents/notes.txt \
  --auth-mode login
```

---

# Upload an Entire Folder

```bash
az storage blob upload-batch \
  --account-name <storage-account-name> \
  --destination democontainer \
  --source <local-folder-path> \
  --auth-mode login
```

Example:

```bash
az storage blob upload-batch \
  --account-name storagemarkabc123 \
  --destination democontainer \
  --source ~/Documents/UploadFolder \
  --auth-mode login
```

---

# Verify Uploaded Files

Run:

```bash
az storage blob list \
  --account-name <storage-account-name> \
  --container-name democontainer \
  --output table \
  --auth-mode login
```

Example:

```bash
az storage blob list \
  --account-name storagemarkabc123 \
  --container-name democontainer \
  --output table \
  --auth-mode login
```

---

# Upload New or Modified Files

After adding new files to your local folder, run:

```bash
az storage blob upload-batch \
  --account-name <storage-account-name> \
  --destination democontainer \
  --source <local-folder-path> \
  --overwrite \
  --auth-mode login
```

Example:

```bash
az storage blob upload-batch \
  --account-name storagemarkabc123 \
  --destination democontainer \
  --source ~/Documents/UploadFolder \
  --overwrite \
  --auth-mode login
```

---

# Scheduled Upload Script

## `script.bat`

```bat
@echo off

az storage blob upload-batch ^
  --account-name <storage-account-name> ^
  --destination democontainer ^
  --source <local-folder-path> ^
  --overwrite ^
  --auth-mode login
```

Example:

```bat
@echo off

az storage blob upload-batch ^
  --account-name storagemarkabc123 ^
  --destination democontainer ^
  --source C:\Uploads ^
  --overwrite ^
  --auth-mode login
```

---

# Create Scheduled Task

Run in Command Prompt as Administrator:

```cmd
schtasks /CREATE /SC minute /MO 5 /TN "Azure Blob Upload Script" /TR C:\script.bat
```

This uploads new or modified files every 5 minutes.

---

# List Containers

```bash
az storage container list \
  --account-name <storage-account-name> \
  --output table \
  --auth-mode login
```

---

# Delete a Blob

```bash
az storage blob delete \
  --account-name <storage-account-name> \
  --container-name democontainer \
  --name samplefile.txt \
  --auth-mode login
```

---

# Cleanup Terraform Resources

```bash
terraform destroy \
-var="resource_group_name=rg_eastus_XXXXX"
```