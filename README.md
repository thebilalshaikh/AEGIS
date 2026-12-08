# AEGIS

**A Terraform-managed AWS infrastructure lab for testing instance recovery,
request-based scaling, and deployments through GitHub Actions.**

AEGIS runs a web application on private EC2 instances across two Availability
Zones in Mumbai (`ap-south-1`). A public Application Load Balancer terminates HTTPS and forwards requests over HTTP to the private EC2 instances. EC2 Auto Scaling replaces unhealthy instances and adjusts
capacity based on requests per target.

**Live demo:** [AEGIS health endpoint](https://aegis.theshaikhbilal.com/health) 

## Architecture
```mermaid
flowchart TD
    Client["Client"] -->|HTTPS 443| ALB

    subgraph VPC["AEGIS VPC · Mumbai"]
        ALB["Public ALB · spans two public subnets"]
        A["Private EC2 app · ap-south-1a"]
        B["Private EC2 app · ap-south-1b"]
        ASG["EC2 Auto Scaling group"]

        ALB --> A
        ALB --> B
        ASG -. manages .-> A
        ASG -. manages .-> B
    end
```


- **Networking:** One VPC with two public and two private subnets. The load
  balancer spans the public subnets. The app instances have no public IPs.
- **Traffic:** The ALB checks `/health`. The app security group accepts HTTP
  only from the ALB security group.
- **Observability:** CloudWatch tracks healthy targets, request volume, and
  5xx errors. A low-healthy-target alarm sends email through Amazon SNS.
- **Terraform state:** A versioned S3 bucket stores state with S3 lockfile locking.




## Verified results

- **Instance recovery:** Manually marked one instance unhealthy. Auto Scaling
  replaced it, and every HTTP request sampled during the test returned `200`.
- **Demand-based scaling:** A five-minute load test produced 1,827 HTTP `200`
  responses and one connection reset. Capacity rose from **2 to 4 instances**,
  then returned to **2**.
- **Alert delivery:** Triggered the CloudWatch alarm, received the SNS email,
  and verified the alarm returned to `OK` after restoring the threshold.
- **HTTPS:** The ALB returned `301` for an HTTP request, preserving the path
  and query string. Following the redirect returned `200 OK`. The
  GitHub Actions Terraform plan reported `No changes`.

## Verify the live demo

```powershell
curl.exe -fsS 'https://aegis.theshaikhbilal.com/health'
curl.exe -sS -D - -o NUL 'http://aegis.theshaikhbilal.com/health?check=1'
```

The HTTPS request returns `ok`. The HTTP request returns `301 Moved Permanently`
with a `Location` header that preserves `/health?check=1` on the HTTPS URL.

## GitHub Actions

1. **Validate.** Pull requests run Terraform formatting and validation checks
   without AWS credentials.
2. **Plan.** A manual workflow on `main` authenticates to AWS through OIDC,
   reads remote state, and compares the configuration with live resources.
3. **Deploy.** A separate AWS role applies a saved plan only when it contains
   exactly one in-place update to the AEGIS CloudWatch dashboard.

The deployment test updated the widget title to **Healthy ALB targets (AEGIS)**.
The new title appeared in CloudWatch, and a follow-up plan reported `No changes`.