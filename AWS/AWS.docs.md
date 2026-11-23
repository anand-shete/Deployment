# Amazon Web Services

Amazon Web Services (AWS) is a comprehensive, on-demand cloud computing platform provided by Amazon. It offers over 200 fully featured services—ranging from computing and storage to artificial intelligence—allowing individuals, startups, and enterprises to build and scale applications without maintaining physical data centers

## Documentation

[AWS Free tier](https://aws.amazon.com/free)
[Amazon web services](https://docs.aws.amazon.com)
[Amazon virtual private cloud](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html)

## Regions

A Region is a physical, geographical location in the world where Amazon has clustered its data centers. Each Region is designed to be completely independent from all the others. Example: The Mumbai region is named ap-south-1

## Availability Zone

An Availability Zone (AZ) consists of one or more separate and isolated data centers within an AWS Region. They have redundant power, networking, and connectivity, but are far enough apart to minimize the risk of a failure in one affecting the others. Every AWS Region contains a minimum of three AZs.

## Data centers

A data center is a physical facility that houses thousands of servers, networking equipment, storage devices, and other critical IT infrastructure.

## Elastic Cloud Compute (EC2)

Amazon Elastic Compute Cloud is a web service that allows us to rent virtual computers (instances) to run applications without investing in our own hardware.

## Elastic Block Storage (EBS)

Elastic Block Storage are the virtual hard drive (storage disk) that you attach to an EC2 instance. All EC2 instances are created with a root volume, which is a type of EBS storage. The free tier limit is 30 GiB/month but check Free tier for any updations.

## Elastic Container Service (ECS)

AWS Elastic Container Service is a fully managed container orchestration service that allows you to run, scale, and manage Docker containers

## CloudFront

AWS CloudFront is a content delivery network (CDN) service offered by Amazon Web Services. It helps deliver static and dynamic web content quickly and efficiently to users globally by caching content at edge locations closer to the end user's location. This reduces latency, improves performance, and makes websites load faster.

## API Gateway

Amazon API Gateway is a fully managed service that enables developers to create, publish, maintain, monitor, and secure APIs at any scale. It acts as a gateway between client applications and backend services, routing requests and responses.

## VPC

Amazon Virtual Private Cloud (Amazon VPC) lets you provision a logically isolated, private network within the AWS cloud, where you can launch resources like EC2 instances

## Fargate

AWS Fargate is a serverless, pay-as-you-go compute engine that allows you to run containers without managing the underlying virtual machines.

## Subnets

A subnet, or subnetwork, is a logical subdivision of an IP network. It's essentially a smaller, more manageable network within a larger network, created by dividing a larger IP address space into smaller, distinct ranges. This allows for more efficient and secure data routing within and between different parts of a network.

## Gateway

In the context of an AWS Virtual Private Cloud (VPC), an internet gateway acts as a bridge or a control point, enabling communication between your VPC and other networks, including the public internet, other VPCs, or your on-premises network.

## NACL

A Network Access Control List (NACL) is a security feature that acts as a virtual firewall, controlling network traffic at the **subnet** level within a Virtual Private Cloud (VPC). It's a set of rules that either allows or denies traffic based on specified criteria like source/destination IP addresses, protocols, and port numbers.

## Security groups

In AWS, a security group acts as a virtual firewall that controls traffic to and from AWS resources like EC2 instances. They operate at the **instance level** rather than entire subnets. These rules specify which inbound and outbound traffic is allowed, based on protocols (TCP, UDP, ICMP), port ranges, and IP addresses. Security groups are **stateful**, so outbound rules are allowed for all traffic.

## Bastion Host

A bastion host (also called a **jump box**) is a dedicated server designed to act as a secure, controlled gateway between an untrusted external network (like the internet) and a secure internal private network.

## SSH Tunneling

SSH tunneling (or SSH port forwarding) is a method used to transmit arbitrary network data securely over an encrypted SSH connection. It encapsulates unencrypted traffic—like web browsing or database queries—inside an encrypted cryptographic wrapper, allowing data to safely traverse untrusted networks and bypass firewalls

## AWS OpenID Connect

Traditionally, you have to generate a permanent AWS Access Key ID and Secret Access Key for an IAM User, copy them, and paste them into your GitHub Repository Secrets. OIDC completely eliminates long-lived password keys. Instead, GitHub and AWS establish a secure handshake trust. Every time pipeline runs, GitHub requests a temporary, short-lived 1-hour authentication token from AWS Security Token Service (STS). Once your deployment finishes, that temporary key automatically expires and becomes useless
