# References

- [Host Static website on S3](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteHosting.html)

## Serving static files using Nginx

1. Make sure to clone repository and install dependencies and run the build script to create a dist directory.

```sh
    npm run build
```

2. Now, we need to serve these static files using Nginx. Below is an example configuration

```
    server {
        listen 443 ssl;
        server_name blogify.anandshete.dev;

        # Add/Change the following configurations
        root /home/anand/Blogify/frontend/dist;
        index index.html;

        location / {
            try_files $uri $uri/ /index.html;
        }
    }
```

3. Reload the nginx configuration

```sh
    sudo nginx -s reload
```

4. Test that your files are accessible over HTTP on your desired domain.

## Adding SSL certificate to domain

1. Install Certbot and Nginx plugin

```sh
    sudo apt install certbot python3-certbot-nginx
```

2. Use certbot to get SSL certifiate for your domain.

```sh
    sudo certbot --nginx -d blogify.anandshete.dev
```

> Certbot auto-renews via cron. Zero maintenance needed once set.

## Serving static websites using S3

1. Create a new bucket to serve your static frontend e.g.`blogify-frontend-static`
2. Uncheck Block all public access box > Create Bucket.
3. Select bucket
   Properties tab > Static website hosting > Enable
4. Hosting type
   Host a static website
   Index document > `index.html` (dont use nested path here)
   (optional) Error document > `dist/index.html` (Don't setup if you decided to use Cloudfront)
5. Now, upload your `dist` folder to the bucket.
   Console > Bucket > Permissions > Bucket policy

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "PublicReadGetObject",
      "Effect": "Allow",
      "Principal": "*",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::blogify-frontend-static/*" // Rename bucket name
    }
  ]
}
```

6. This adds a `GetObject` policy to your S3 bucket. To get the website endpoint
   Properties tab > Static website hosting > Bucket website endpoint
   Combined with allow public access will allow anyone over internet to access your static website.

## Adding SSL certificate using AWS Certificate Manager (ACM)

Note that all CloudFront HTTPS certifiates must be in us-east-1 for global distribution.
Select the `us-east-1` region first.
Go to AWS Certificate Manager > Certificates > Request certificate > Request public certificate. Enter domain name:
`blogify.anandshete.dev`
Click Request. Then add the `CNAME` name and `CNAME` value as specific in the certificate to your DNS provider.

## Setup CloudFront as CDN

1. To setup CloudFront as a layer before your AWS S3 bucket.
   CloudFront > Distributions > Create distribution
2. Get Started
   Distribution name: blogify-frontend-cdn
   Distribution type: Single website or app > Next
3. Specify origin
   Origin type > Amazon S3
   Origin > S3 origin > Bucket hosted URL eg. `blogify-frontend-static.s3-website.ap-south-1.amazonaws.com`
   Origin Path (optional) eg. `/dist` if your files are not at root in S3 bucket, refer [this](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/DownloadDistValuesOrigin.html#DownloadDistValuesOriginPath)
   Customize origin settings > Protocol > HTTP only > Next
4. Enable Security
   It is highly recommended to enable WAF for production. $14.00/month est.
   Web Application Firewall (WAF) > Do not enable security protections > Next
5. Review and Create
   Create Distribution
6. General > Alternate domain names > Add domain
   Make sure that you have setup certifiate on AWS ACM.
   Configure domains > Domains > blogify.anandshete.dev > Next
   Get TLS certificate > Select domain > Next
   Review changes > Add domains
7. General > Route domains to Cloudfront.
   Copy the name and value and add a CNAME record to your DNS provider
8. Make sure that Behaviors tab > Redirect HTTP to HTTPS is setup. To avoid the 404 errors on page reloads
   Error Pages > Create custom error response > HTTP error code > 404
   Customize error response > Yes > /index.html (relative to Origin Path you setup earlier)
   HTTP Response code > 200
   Key does not exists and 404 messages should disappear completely. Test if entire website is functional.

## Cloudfront same backend domain configuration

1. If frontend and backend both are on `blogify.anandshete.dev`, we need to tell Cloudfront to route requests
   Cloudfront > Distributions > Origins > Create Origin
2. Enter following
   Origin domain: EC2 public DNS (eg. `ec2-3-123-123-123.ap-south-1.compute.amazonaws.com`)
   Protocol: HTTPS only
   Origin path: empty
   Name: Backend EC2
3. Go to Behaviors tab > Create Behavior
   Path pattern: `/api/v1/*`
   Origin and origin group: Backend EC2
   Viewer protocol policy: Redirect HTTP to HTTPS
   Allowed HTTP methods: GET, HEAD, OPTIONS, PUT, POST, PATCH, DELETE
   Cache policy > CachingDisabled
4. Create Behavior
   CloudFront -> EC2 -> is HTTPs, since Nginx is reverse proxied we need to enable HTTPs on Nginx too
   Generate an SSL cert for Nginx config by temporarily changing to EC2 IP if using Google OAuth
   Make sure that `/api/v1/*` has higher precedence than Default (\*)
   Final flow should become
   CloudFront (HTTPs) -> EC2 -> Nginx (HTTPs) -> App (HTTP)
