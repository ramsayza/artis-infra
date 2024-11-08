# TODO

## Infrastructure Tasks

1. **Add in Automation of Karpenter Install**
   - Automate the installation and configuration of [Karpenter](https://karpenter.sh/) for Kubernetes cluster provisioning.
   - Ensure the automation handles configuration, scaling policies, and integration with the cluster's autoscaler.
   - Validate the installation with test workloads to ensure optimal resource allocation and scaling.

2. **Setup Run Atlantis**
   - Deploy [Atlantis](https://www.runatlantis.io/) for automated Terraform pull request automation and collaboration.
   - Configure webhooks and permissions for the repository integration.
   - Ensure secure authentication, and set up proper roles and access policies for users to approve and apply changes.
   - Test workflows to validate that pull request automation and Terraform plans/applies function correctly.

3. **Setup CloudTrail Audit Logs to Admin Account**
   - Configure [AWS CloudTrail](https://aws.amazon.com/cloudtrail/) to send audit logs to a designated admin account.
   - Ensure logs are centralized and stored securely in an S3 bucket with appropriate encryption and permissions.
   - Set up alerts for any critical activities or unauthorized access attempts based on the logs.
   - Document and verify compliance with audit and security policies.
  
4. **Automate FluxCD Install**
   - Automate the installation and configuration of [FluxCD](https://fluxcd.io/) for GitOps-driven continuous delivery.
   - Ensure integration with Kubernetes clusters and configure Flux to sync desired state from Git repositories.
   - Validate that changes to manifests and infrastructure definitions are automatically applied and monitored.
   - Implement security best practices for Git repository access and secret management.

5. **Write Terraform Variables (ACM SSL ID and Route53 Zone ID) to FluxCD Config**
   - Extract relevant Terraform output variables, such as ACM SSL certificate ID and Route53 Zone ID.
   - Automatically write these values to the appropriate FluxCD configuration files in the GitHub repository.
   - Ensure the variables are securely stored and properly referenced within FluxCD manifests.
   - Test integration to validate that the correct values are being used for deployments.
