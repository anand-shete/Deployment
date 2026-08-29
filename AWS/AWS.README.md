# Detailed Folder Structure

**[AWS Docs](./AWS.docs.md)**

- General information gathered from my experience.

**[EC2 deployment](./EC2.deploy.md)**

- Deployment to production in an AWS EC2 instance
- Adding SSL certificate to domain
- Secure Shell Copy (SCP) to transfer files.
- Common Firewall rules

**[Static files hosting](./AWS.static.md)**:

- Serving static files using Nginx
- Serving static websites using S3
- Adding SSL certificate using AWS Certificate Manager (ACM)

**[AWS RDS](./AWS.RDS.md)**
- Create and connect to AWS RDS instance
- 


## AWS Securiity Best Practices

1. Use **AWS IAM Roles** to allow role-based access only to specific users.
2. Avoid using Elastic IP address for EC2 instance if priority is cost efficiency.
3. Use a port other than 22 (_default_) to connect to SSH.
