# ServLessAWS

Terraform for a small serverless API on AWS. I wrote it in June 2023 as a DevOps training exercise.

A request goes through API Gateway to a Go Lambda, which looks up a file record in a MySQL database on RDS.

| File | What it creates |
|---|---|
| `main.tf` | VPC, public subnet, internet gateway, S3 bucket, EC2 instance for loading data into the database |
| `rds.tf` | MySQL database, two private subnets, NAT gateway, security group |
| `lambda.tf` | Lambda function, its IAM role, API Gateway |
| `creditentias.tf` | SSH key pair for the EC2 instance |

The Lambda logs in to the database with a temporary IAM token instead of a stored password.

## What's missing

- The Go source and sample data came with the exercise, so they aren't included. `lambda.tf` expects a build at `files/deployment.zip` and won't deploy without one.
- The exercise also had a second Lambda for exporting statistics to S3. I didn't get to it.

## Before you reuse it

- The security group opens SSH and MySQL to any address. Restrict it first.
- The `go1.x` Lambda runtime has been retired by AWS.
- The NAT gateway, RDS and EC2 instance cost money while they run.
- Set the database password with `TF_VAR_db_password`.
