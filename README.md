# AWS Floci

Setup: [Install](Setup/README.md) · [Start &amp; Stop](Setup/Start-Stop.md) · [Troubleshooting](Setup/Troubleshooting.md)

## Daily Commands

```sh
floci aws start --detach               # start floci
floci aws wait --timeout 2m            # wait until ready
eval "$(floci aws env -o text)"        # connect terminal
echo "$AWS_ENDPOINT_URL"               # check local url
floci aws status                       # check status
floci aws logs --tail 50               # view logs
floci aws reset                        # clear all data
floci aws stop --remove                # stop floci
```

- UI: `http://localhost:4566`
- Keep data: `floci aws start --persist ./floci-data`
- New tab: run `eval "$(floci aws env -o text)"` again

## Roadmap (8 Phases · 46 Topics)

### [Phase-01: Cloud Infrastructure](Phase-01/README.md)

- [X] **01. IAM** — Identity and Access Management ([README](Phase-01/01-IAM/README.md) · [Tasks](Phase-01/01-IAM/Tasks.md) · [Commands](Phase-01/01-IAM/Commands.md))
- [X] **02. VPC** — Virtual Private Cloud ([README](Phase-01/02-VPC/README.md) · [Tasks](Phase-01/02-VPC/Tasks.md) · [Commands](Phase-01/02-VPC/Commands.md))
- [ ] **03. EC2** — Virtual Servers ([README](Phase-01/03-EC2/README.md) · [Tasks](Phase-01/03-EC2/Tasks.md) · [Commands](Phase-01/03-EC2/Commands.md))
- [ ] **04. EBS** — Block Storage ([README](Phase-01/04-EBS/README.md) · [Tasks](Phase-01/04-EBS/Tasks.md) · [Commands](Phase-01/04-EBS/Commands.md))

### [Phase-02: Database &amp; Storage](Phase-02/README.md)

- [ ] **05. S3** — Object Storage ([README](Phase-02/05-S3/README.md) · [Tasks](Phase-02/05-S3/Tasks.md) · [Commands](Phase-02/05-S3/Commands.md))
- [ ] **06. RDS** — Relational Database ([README](Phase-02/06-RDS/README.md) · [Tasks](Phase-02/06-RDS/Tasks.md) · [Commands](Phase-02/06-RDS/Commands.md))
- [ ] **07. DynamoDB** — NoSQL Database ([README](Phase-02/07-DynamoDB/README.md) · [Tasks](Phase-02/07-DynamoDB/Tasks.md) · [Commands](Phase-02/07-DynamoDB/Commands.md))
- [ ] **08. ElastiCache** — Redis and Caching ([README](Phase-02/08-ElastiCache/README.md) · [Tasks](Phase-02/08-ElastiCache/Tasks.md) · [Commands](Phase-02/08-ElastiCache/Commands.md))
- [ ] **09. EFS** — Shared File Storage ([README](Phase-02/09-EFS/README.md) · [Tasks](Phase-02/09-EFS/Tasks.md) · [Commands](Phase-02/09-EFS/Commands.md))

### [Phase-03: Networking &amp; Security](Phase-03/README.md)

- [ ] **10. Route 53** — DNS Management ([README](Phase-03/10-Route-53/README.md) · [Tasks](Phase-03/10-Route-53/Tasks.md) · [Commands](Phase-03/10-Route-53/Commands.md))
- [ ] **11. ACM** — SSL/TLS Certificates ([README](Phase-03/11-ACM/README.md) · [Tasks](Phase-03/11-ACM/Tasks.md) · [Commands](Phase-03/11-ACM/Commands.md))
- [ ] **12. CloudFront** — Content Delivery Network ([README](Phase-03/12-CloudFront/README.md) · [Tasks](Phase-03/12-CloudFront/Tasks.md) · [Commands](Phase-03/12-CloudFront/Commands.md))
- [ ] **13. WAF** — Web Application Firewall ([README](Phase-03/13-WAF/README.md) · [Tasks](Phase-03/13-WAF/Tasks.md) · [Commands](Phase-03/13-WAF/Commands.md))
- [ ] **14. Shield** — DDoS Protection ([README](Phase-03/14-Shield/README.md) · [Tasks](Phase-03/14-Shield/Tasks.md) · [Commands](Phase-03/14-Shield/Commands.md))
- [ ] **15. Secrets Manager** — Credentials Management ([README](Phase-03/15-Secrets-Manager/README.md) · [Tasks](Phase-03/15-Secrets-Manager/Tasks.md) · [Commands](Phase-03/15-Secrets-Manager/Commands.md))
- [ ] **16. NAT Gateway** — Private Network Internet Access ([README](Phase-03/16-NAT-Gateway/README.md) · [Tasks](Phase-03/16-NAT-Gateway/Tasks.md) · [Commands](Phase-03/16-NAT-Gateway/Commands.md))

### [Phase-04: Scaling &amp; Monitoring](Phase-04/README.md)

- [ ] **17. ELB** — Elastic Load Balancing ([README](Phase-04/17-ELB/README.md) · [Tasks](Phase-04/17-ELB/Tasks.md) · [Commands](Phase-04/17-ELB/Commands.md))
- [ ] **18. EC2 Auto Scaling** — Automatic Server Scaling ([README](Phase-04/18-EC2-Auto-Scaling/README.md) · [Tasks](Phase-04/18-EC2-Auto-Scaling/Tasks.md) · [Commands](Phase-04/18-EC2-Auto-Scaling/Commands.md))
- [ ] **19. Aurora** — Relational Database ([README](Phase-04/19-Aurora/README.md) · [Tasks](Phase-04/19-Aurora/Tasks.md) · [Commands](Phase-04/19-Aurora/Commands.md))
- [ ] **20. CloudWatch** — Monitoring and Logging ([README](Phase-04/20-CloudWatch/README.md) · [Tasks](Phase-04/20-CloudWatch/Tasks.md) · [Commands](Phase-04/20-CloudWatch/Commands.md))
- [ ] **21. CloudTrail** — Activity Auditing ([README](Phase-04/21-CloudTrail/README.md) · [Tasks](Phase-04/21-CloudTrail/Tasks.md) · [Commands](Phase-04/21-CloudTrail/Commands.md))

### [Phase-05: Docker &amp; Kubernetes](Phase-05/README.md)

- [ ] **22. ECR** — Docker Image Registry ([README](Phase-05/22-ECR/README.md) · [Tasks](Phase-05/22-ECR/Tasks.md) · [Commands](Phase-05/22-ECR/Commands.md))
- [ ] **23. ECS** — Container Orchestration ([README](Phase-05/23-ECS/README.md) · [Tasks](Phase-05/23-ECS/Tasks.md) · [Commands](Phase-05/23-ECS/Commands.md))
- [ ] **24. Fargate** — Serverless Containers ([README](Phase-05/24-Fargate/README.md) · [Tasks](Phase-05/24-Fargate/Tasks.md) · [Commands](Phase-05/24-Fargate/Commands.md))
- [ ] **25. EKS** — Managed Kubernetes ([README](Phase-05/25-EKS/README.md) · [Tasks](Phase-05/25-EKS/Tasks.md) · [Commands](Phase-05/25-EKS/Commands.md))

### [Phase-06: DevOps &amp; CI/CD](Phase-06/README.md)

- [ ] **26. CodePipeline** — CI/CD Automation ([README](Phase-06/26-CodePipeline/README.md) · [Tasks](Phase-06/26-CodePipeline/Tasks.md) · [Commands](Phase-06/26-CodePipeline/Commands.md))
- [ ] **27. CodeBuild** — Build and Testing ([README](Phase-06/27-CodeBuild/README.md) · [Tasks](Phase-06/27-CodeBuild/Tasks.md) · [Commands](Phase-06/27-CodeBuild/Commands.md))
- [ ] **28. CodeDeploy** — Automated Deployment ([README](Phase-06/28-CodeDeploy/README.md) · [Tasks](Phase-06/28-CodeDeploy/Tasks.md) · [Commands](Phase-06/28-CodeDeploy/Commands.md))
- [ ] **29. CloudFormation** — Infrastructure as Code ([README](Phase-06/29-CloudFormation/README.md) · [Tasks](Phase-06/29-CloudFormation/Tasks.md) · [Commands](Phase-06/29-CloudFormation/Commands.md))
- [ ] **30. AWS CDK** — Infrastructure Development ([README](Phase-06/30-AWS-CDK/README.md) · [Tasks](Phase-06/30-AWS-CDK/Tasks.md) · [Commands](Phase-06/30-AWS-CDK/Commands.md))
- [ ] **31. Systems Manager** — Infrastructure Management ([README](Phase-06/31-Systems-Manager/README.md) · [Tasks](Phase-06/31-Systems-Manager/Tasks.md) · [Commands](Phase-06/31-Systems-Manager/Commands.md))

### [Phase-07: Microservices &amp; Messaging](Phase-07/README.md)

- [ ] **32. SQS** — Message Queues ([README](Phase-07/32-SQS/README.md) · [Tasks](Phase-07/32-SQS/Tasks.md) · [Commands](Phase-07/32-SQS/Commands.md))
- [ ] **33. SNS** — Pub/Sub Notifications ([README](Phase-07/33-SNS/README.md) · [Tasks](Phase-07/33-SNS/Tasks.md) · [Commands](Phase-07/33-SNS/Commands.md))
- [ ] **34. SES** — Email Service ([README](Phase-07/34-SES/README.md) · [Tasks](Phase-07/34-SES/Tasks.md) · [Commands](Phase-07/34-SES/Commands.md))
- [ ] **35. Lambda** — Serverless Computing ([README](Phase-07/35-Lambda/README.md) · [Tasks](Phase-07/35-Lambda/Tasks.md) · [Commands](Phase-07/35-Lambda/Commands.md))
- [ ] **36. API Gateway** — API Management ([README](Phase-07/36-API-Gateway/README.md) · [Tasks](Phase-07/36-API-Gateway/Tasks.md) · [Commands](Phase-07/36-API-Gateway/Commands.md))
- [ ] **37. EventBridge** — Event-Driven Architecture ([README](Phase-07/37-EventBridge/README.md) · [Tasks](Phase-07/37-EventBridge/Tasks.md) · [Commands](Phase-07/37-EventBridge/Commands.md))
- [ ] **38. Step Functions** — Workflow Automation ([README](Phase-07/38-Step-Functions/README.md) · [Tasks](Phase-07/38-Step-Functions/Tasks.md) · [Commands](Phase-07/38-Step-Functions/Commands.md))
- [ ] **39. MSK** — Managed Apache Kafka ([README](Phase-07/39-MSK/README.md) · [Tasks](Phase-07/39-MSK/Tasks.md) · [Commands](Phase-07/39-MSK/Commands.md))

### [Phase-08: AI &amp; Data Engineering](Phase-08/README.md)

- [ ] **40. Bedrock** — Generative AI ([README](Phase-08/40-Bedrock/README.md) · [Tasks](Phase-08/40-Bedrock/Tasks.md) · [Commands](Phase-08/40-Bedrock/Commands.md))
- [ ] **41. SageMaker AI** — Machine Learning ([README](Phase-08/41-SageMaker-AI/README.md) · [Tasks](Phase-08/41-SageMaker-AI/Tasks.md) · [Commands](Phase-08/41-SageMaker-AI/Commands.md))
- [ ] **42. Textract** — Document Text Extraction ([README](Phase-08/42-Textract/README.md) · [Tasks](Phase-08/42-Textract/Tasks.md) · [Commands](Phase-08/42-Textract/Commands.md))
- [ ] **43. Rekognition** — Image and Video Analysis ([README](Phase-08/43-Rekognition/README.md) · [Tasks](Phase-08/43-Rekognition/Tasks.md) · [Commands](Phase-08/43-Rekognition/Commands.md))
- [ ] **44. Glue** — Data Processing ([README](Phase-08/44-Glue/README.md) · [Tasks](Phase-08/44-Glue/Tasks.md) · [Commands](Phase-08/44-Glue/Commands.md))
- [ ] **45. Athena** — Data Querying ([README](Phase-08/45-Athena/README.md) · [Tasks](Phase-08/45-Athena/Tasks.md) · [Commands](Phase-08/45-Athena/Commands.md))
- [ ] **46. Redshift** — Data Warehousing ([README](Phase-08/46-Redshift/README.md) · [Tasks](Phase-08/46-Redshift/Tasks.md) · [Commands](Phase-08/46-Redshift/Commands.md))

## Parts & Flags Explained

| Part / Flag                  | Meaning                                 |
| ---------------------------- | --------------------------------------- |
| `floci aws`                | Target local AWS emulator               |
| `start`                    | Start emulator container                |
| `--detach`                 | Run container in background             |
| `wait`                     | Pause until ready                       |
| `--timeout 2m`             | Stop waiting after 2 minutes            |
| `eval "$(...)"`            | Run printed `export` lines in shell   |
| `env -o text`              | Print env vars as plain text            |
| `echo "$AWS_ENDPOINT_URL"` | Show active AWS endpoint URL            |
| `status`                   | Show container health and version       |
| `logs`                     | Show emulator server logs               |
| `--tail 50`                | Show last 50 log lines                  |
| `reset`                    | Delete all data, keep container running |
| `stop`                     | Stop emulator container                 |
| `--remove`                 | Also delete stopped container           |
| `--persist ./floci-data`   | Save data to local folder               |
