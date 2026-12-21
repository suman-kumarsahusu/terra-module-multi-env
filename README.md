🚀 Multi-Environment AWS Infrastructure with Terraform Modules




📌 Project Overview & What I Built

In this project, I designed and automated a multi-environment AWS infrastructure supporting Development (dev), Staging (stg), and Production (prd) using Terraform modules. Rather than writing separate, repetitive Terraform configurations for each stage of the software lifecycle, I built a single, reusable child module (./app-env-multi) that acts as a standardized blueprint for provisioning Amazon EC2 compute instances, Amazon S3 storage buckets, and Amazon DynamoDB tables.
From the root main.tf configuration, I orchestrated all three environments simultaneously by calling the shared module with environment-specific input variables. By passing dynamic parameters—such as environment names, instance counts, and instance sizes—I ensured that every environment remains completely isolated in AWS without resource naming collisions. This approach mirrors real-world DevOps workflows where infrastructure must be consistent, repeatable, and easy to scale across environments.
To balance performance with cloud cost optimization, I tailored the compute capacity to match each environment's workload requirements. For Development, I provisioned a lightweight t2.micro instance for rapid testing; for Staging, I stepped up to a t2.small instance to mirror production behavior during QA; and for Production, I scaled out to two t2.medium instances to support live traffic and higher availability.

🏗️ Architecture Diagram


(Note: Upload your architecture image to the repository as architecture.png or update the file path above)

Environment Breakdown


Environment	Purpose	Compute (EC2)	Storage (S3)	Database (DynamoDB)
Dev (dev)
	Rapid feature testing & development	1x t2.micro	Isolated Dev Bucket	Dev Table (studentID)
Staging (stg)
	Pre-production QA & integration testing	1x t2.small	Isolated Stg Bucket	Stg Table (studentID)
Production (prd)
	Live, high-availability workloads	2x t2.medium	Isolated Prd Bucket	Prd Table (studentID)

Environment BreakdownExport to Sheets

📂 Repository Structure

Show Code

🛠️ Key DevOps & Terraform Practices Applied

• DRY (Don't Repeat Yourself) Infrastructure: Eliminated code duplication by encapsulating EC2, S3, and DynamoDB resources inside a reusable local module (./app-env-multi).
• Strict Environment Isolation: Used var.env prefixes and tags across all AWS resources so dev, stg, and prd coexist safely in the same AWS account without conflicts.
• Cost Optimization & Right-Sizing: Applied FinOps best practices by sizing down non-production compute (t2.micro / t2.small) while reserving higher compute capacity (2x t2.medium) for Production.
• Repeatable & Drift-Free Provisioning: Replaced error-prone manual AWS Console setup with declarative Infrastructure as Code (terraform plan and terraform apply).

🚀 How to Run This Project


Prerequisites

• Terraform (>= 1.5.0) installed locally
• AWS CLI configured with valid IAM permissions (aws configure)

Step-by-Step Execution

1. Clone the repository:bash
git clone https://github.com/suman-kumarsahu/terra-module-multi-env.git
cd terra-module-multi-env
Use code with caution.
2. Initialize Terraform (downloads AWS provider & links local modules):bash
terraform init
Use code with caution.
3. Validate configuration syntax and preview changes:bash
terraform validate
terraform plan
Use code with caution.
4. Deploy the multi-environment infrastructure:bash
terraform apply -auto-approve
Use code with caution.
5. Destroy all resources after testing (to prevent AWS charges):bash
terraform destroy -auto-approve
Use code with caution.

💡 Planned Improvements

• Remote State & Locking: Migrate local state to an S3 remote backend with DynamoDB state locking to support team collaboration.
• Dynamic for_each Refactoring: Consolidate the three module blocks in main.tf into a single for_each loop driven by a locals map.
• CI/CD Pipeline Integration: Add a GitHub Actions workflow to automate terraform fmt, terraform validate, and terraform plan on pull requests.

👨‍💻 Author

Suman Kumar Sahu
DevOps & Cloud Engineer
🌐 Portfolio: sumansahu-devops.netlify.app
