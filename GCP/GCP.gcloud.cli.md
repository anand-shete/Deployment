# Google Cloud CLI

## Core Configuration & Setup

Commands to log in and manage your local settings.

| Command                                                                | What It Does                                                                                 |
| ---------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| `gcloud init`                                                          | Sets up the CLI for the first time (logs you in and creates your default profile).           |
| `gcloud auth login`                                                    | Logs you into your Google Cloud account via a browser window.                                |
| `gcloud auth list`                                                     | List all logged in Google accounts                                                           |
| `gcloud config list`                                                   | Shows the settings inside your currently active profile (use `--all` to see unset defaults). |
| `gcloud config configurations create <name>`                           | Create your own custom `<name>` configuration                                                |
| `gcloud config configurations rename <old-name> --new-name=<new-name>` | Rename an **inacive** configuration from `<old-name>` to `<new-name>`                        |
| `gcloud config configurations list`                                    | Lists all saved configurations                                                               |
| `gcloud config configurations activate [NAME]`                         | Switch to different profile from above list                                                  |
| `gcloud config set account [ACCOUNT]`                                  | Set a default email configuration                                                            |
| `gcloud config set project [PROJECT_ID]`                               | Set a default project ID configuration                                                       |
| `gcloud projects list`                                                 | List all projects of current configuration                                                   |

## Compute Engine (Virtual Machines)

Commands to create, control, and connect to virtual machines (VMs).

| Command                                     | What It Does                                                                      |
| ------------------------------------------- | --------------------------------------------------------------------------------- |
| `gcloud compute instances list`             | Lists all VMs in your active project.                                             |
| `gcloud compute instances create [VM_NAME]` | Creates a new VM with default or custom hardware and OS settings.                 |
| `gcloud compute instances start [VM_NAME]`  | Boots up a stopped VM.                                                            |
| `gcloud compute instances stop [VM_NAME]`   | Shuts down a running VM to stop CPU/memory charges (storage charges still apply). |
| `gcloud compute ssh [VM_NAME]`              | Connects to your VM terminal securely and handles SSH keys automatically.         |

## Cloud Storage (Buckets & Files)

Commands to manage files and folders in the cloud (`gcloud storage` replaces the legacy `gsutil` tool).

| Command                                             | What It Does                                                                       |
| --------------------------------------------------- | ---------------------------------------------------------------------------------- |
| `gcloud storage buckets list`                       | Lists all storage buckets in your active project.                                  |
| `gcloud storage buckets create gs://[BUCKET_NAME]`  | Creates a new bucket (the name must be unique across all of Google Cloud).         |
| `gcloud storage cp [LOCAL_FILE] gs://[BUCKET_NAME]` | Copies a file from your computer to a cloud bucket (works in reverse to download). |
| `gcloud storage ls gs://[BUCKET_NAME]`              | Lists all files stored inside a specific bucket.                                   |

## Google Kubernetes Engine (GKE)

Commands to manage Kubernetes clusters and connect kubectl.

| Command                                                    | What It Does                                                                                |
| ---------------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| `gcloud container clusters list`                           | Lists all Kubernetes clusters in your active project.                                       |
| `gcloud container clusters get-credentials [CLUSTER_NAME]` | Saves cluster login details to your local kubeconfig so kubectl commands can connect to it. |

## Serverless (Cloud Run & Cloud Run Functions)

Commands to deploy code and containers without managing servers.

| Command                                   | What It Does                                                                                                                |
| ----------------------------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| `gcloud run deploy [SERVICE_NAME]`        | Deploys a container image—or builds directly from source code—into a live web service.                                      |
| `gcloud run services list`                | Lists all deployed Cloud Run services and their public URLs.                                                                |
| `gcloud functions deploy [FUNCTION_NAME]` | Deploys a single-purpose function triggered by HTTP requests or cloud events (also managed via gcloud run deploy --source). |

## System & Component Management

Commands to update and troubleshoot your local gcloud installation.

| Command                                      | What It Does                                                                                         |
| -------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| `gcloud -v`                                  | Check current version info                                                                           |
| `gcloud components update`                   | Updates gcloud and all installed add-on tools to the latest version.                                 |
| `gcloud components install [COMPONENT_NAME]` | Installs optional add-on tools (such as kubectl or gke-gcloud-auth-plugin).                          |
| `gcloud info`                                | Prints diagnostic details about your local setup, file paths, and active config for troubleshooting. |
