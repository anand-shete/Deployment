# AWS CLI

The AWS Command Line Interface (AWS CLI) is an open-source, unified tool that allows you to manage and control Amazon Web Services (AWS) resources directly from your terminal or command prompt instead of AWS Management Console.

## Documentation

[Install or Update AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)

Install AWS CLI for single user

```sh
curl -fsSL https://awscli.amazonaws.com/v2/install.sh | bash
```

Update AWS CLI

```sh
aws update
```

## AWS CLI

List all IAM users

```sh
aws configure list-profiles
```

Add an IAM user to aws

```sh
aws configure --profile <name>
```
