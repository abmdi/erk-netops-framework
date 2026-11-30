hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 3.0"
    }
  }

  required_version = ">= 0.12"
}

provider "aws" {
  region = var.region
}

# Defining the Transit Gateway resource
resource "aws_ec2_transit_gateway" "example" {
  description = var.transit_gateway_description
  tags = {
    Name = var.transit_gateway_name
  }
}

# Defining the CI/CD pipeline for Terraform deployment
resource "aws_codepipeline" "example" {
  name     = "TransitGatewayPipeline"
  role_arn = var.codepipeline_role_arn

  artifact_store {
    location = var.s3_bucket
    type     = "S3"
  }

  stage {
    name = "Source"

    action {
      name             = "Source"
      category         = "Source"
      owner            = "AWS"
      provider         = "CodeCommit"
      version          = "1"
      output_artifacts = ["source_output"]

      configuration = {
        RepositoryName = var.codecommit_repo
        BranchName     = var.codecommit_branch
      }
    }
  }

  stage {
    name = "Deploy"

    action {
      name             = "Deploy"
      category         = "Deploy"
      owner            = "AWS"
      provider         = "CodeBuild"
      version          = "1"
      input_artifacts  = ["source_output"]

      configuration = {
        ProjectName = var.codebuild_project
      }
    }
  }
}

# Variables for reusability and customization
variable "region" {
  description = "The AWS region to deploy resources"
  type        = string
  default     = "us-west-2"
}

variable "transit_gateway_description" {
  description = "Description for the Transit Gateway"
  type        = string
  default     = "Example Transit Gateway"
}

variable "transit_gateway_name" {
  description = "Name tag for the Transit Gateway"
  type        = string
  default     = "example-tgw"
}

variable "codepipeline_role_arn" {
  description = "IAM Role ARN for CodePipeline"
  type        = string
}

variable "s3_bucket" {
  description = "S3 bucket for storing pipeline artifacts"
  type        = string
}

variable "codecommit_repo" {
  description = "CodeCommit repository for source code"
  type        = string
}

variable "codecommit_branch" {
  description = "Branch of the CodeCommit repository"
  type        = string
  default     = "main"
}

variable "codebuild_project" {
  description = "CodeBuild project for deploying Terraform"
  type        = string
}
