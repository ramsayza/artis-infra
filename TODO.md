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
