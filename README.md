# Terraform S3 - Day 4

This project creates an S3 Bucket and Files inside it using Terraform.
We used **Moto (LocalStack)** as fake AWS on `localhost:4566`, so no real AWS cost.

## What We Learned

1.  **S3 Bucket** - Creates a bucket to store files
2.  **depends_on** - One file waits for another file to be created first
3.  **count** - Creates many same files using numbers [0,1,2,3,4]
4.  **for_each** - Creates many files using names ["raw","clean","final"]
5.  **content vs source** - `content` writes text directly, `source` uploads a file from laptop

## How To Run

```bash
# Start fake AWS
moto_server -p 4566

# Init
terraform init

# See plan
terraform plan

# Create everything
terraform apply -auto-approve

# List files in bucket
aws --endpoint-url=http://localhost:4566 s3 ls s3://syedmuzammil-tf-day-4-2026 --recursive

# See content of a file
aws --endpoint-url=http://localhost:4566 s3 cp s3://syedmuzammil-tf-day-4-2026/data/raw.txt -

# Destroy all
terraform destroy -auto-approve
