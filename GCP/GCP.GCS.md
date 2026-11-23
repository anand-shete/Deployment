# Google Cloud Storage

Google Cloud Storage is an object storage web service on Google Cloud Platform (GCP) for storing and accessing unstructured data—such as images, videos, backups, and application files—over the internet

## Create a Bucket

1. Sidebar > Cloud Storage > Buckets
2. Click on **Create**
3. Pick a globally unique name > Continue
4. Location Type > Region > `asia-south1`
5. Storage Class > Set a default class > Standard
6. Check `Enforce public access prevention on this bucket` if you want to prevent public access.  
   Access control > Keep it Uniform (Fine-grained uses ACLs which is legacy)  
   IP Filtering (If access must be limited to a range of IPs)
7. Click **Create**

## Public Bucket

Follow below steps to make a google bucket public

1. Click your Bucket > Permissions tab
2. Public access > **Remove Public Access Prevention** only if visible
3. Permisssion > Grant Access > Add principals > New principal > `allUsers`
4. Assign roles > Search and add `Storage Object Viewer`
5. Click **Save** > Allow Public Access
