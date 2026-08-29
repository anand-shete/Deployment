## Create AWS ECR Private Registry

1. Select `ap-south-1` region in AWS Console.

2. Go to Amazom ECR > **Private Registry** > **Create Repository**
   Give it a name e.g. `metaverse/api`

3. Image tag settings > Select **Immutable**

4. Click **Create**

## Enable Lifecycle Policy

By default, AWS ECR will store every single Docker image your CI/CD builds forever. Create a Lifecycle Policy to automatically delete old, unused images

1. Click newly created Private repository in ECR dashboard

2. Click **Lifecycle Policy** > **Create Rule**
   Rule priority: `1`
   Description: `Delete old untagged and expired builds`
   Image tag status: `Any` (or `Untagged` if you prefer)
   Match criteria: `Image count`
   Image count before action: `5` (to delete images after 5)
   Rule Action: `Expire`

3. **Save** and **Confirm**

## Enable Basic Scanning

Basic scanning automatically catches outdated libraries or operating system security flaws in your container before they can be exploited on your live servers.

1. From ECR dashboard, click **Private Registry** > **Features and Settings** > **Scanning**

2. Scan Type > Select **Basic scanning**

3. Select **Scan on push all repositories** to scan all ECR repositories on push.

4. Click **Save**

## Set Up OIDC in AWS

1. Go to AWS IAM Console

2. From left panel, select Access Management > **Identity Providers** > **Add Provider**

3. Provider type: OpenID Connect
   Provider URL: `https://token.actions.githubusercontent.com` (specific to GitHub Actions)
   Audience: `sts.amazonaws.com`

4. Click **Add Provider**

### Create the IAM Role for GitHub Actions

1. On the IAM left sidebar, click **Roles** > **Create role** > **Web identity**

2. Identity provider : `token.actions.githubusercontent.com` from dropdown
   Audience: `sts.amazonaws.com`
   GitHub organization: `anand-shete` (for personal repo else Organization name)
   GitHub repository: `https://github.com/anand-shete/2D-Metaverse`
   GitHub branch: `main`
   Click **Next**

3. Select **Use existing policy**
   Select `AmazonEC2ContainerRegistryPowerUser` from Permission Policies > **Next**

4. Role Name: e.g. `metaverse-aws-ecr-push-role`
   Description (Optinal)
   Make sure that Trust policy contains Github repository level access
   Click **Create Role**

5. Make sure that **Roles** > **`metaverse-aws-ecr-push-role`** > **Trust Relationships** policy field `token.actions.githubusercontent.com:sub` is correct. Your policy should look **similar** to this

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::<AWS_account_ID>:oidc-provider/token.actions.githubusercontent.com"
      },
      "Action": "sts:AssumeRoleWithWebIdentity",
      "Condition": {
        "StringEquals": {
          "token.actions.githubusercontent.com:aud": "sts.amazonaws.com",
          "token.actions.githubusercontent.com:sub": "repo:anand-shete/2D-Metaverse:ref:refs/heads/main"
        }
      }
    }
  ]
}
```

### Create IAM user to Pull ECR Images

1. Go to IAM console > IAM users > Create user

2. Username: `metaverse-ecr-user`
   Click **Next**

3. Permissions options: `Attach policies directly`
   Attach `AmazonEC2ContainerRegistryReadOnly` policy to user
   Click **Next**

4. Click **Create User**

5. Select IAM User > **Security Credentials** > **Create Access Key**
   Select Command Line Interface > Confirmation checkbox > **Next**

6. [Install or Update AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) inside EC2 instance and login using this user to pull Docker Images from ECR
