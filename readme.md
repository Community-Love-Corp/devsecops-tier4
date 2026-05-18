# Deploy a Complex app Azure Kubernetes

## 1.0 SUMMARY

See Section 7.0 Version, Version 1.0. <More coming>

## 2.0 Administration

### 2.1 Change Log

```txt
| ID | Date        | Author   | Description                     |
|----|-------------|----------|---------------------------------|
| 0.1| 16 May 2026 | Sarna, J.| First Draft                     |
| 1.0| 19 May 2026 | Sarna, J.| Published                       |
| 1.1| 19 May 2026 | Sarna, J.| Added Ansible- See Version 1.02 |
```

### 2.2 Related Documents

### 2.3 Table of Contents

### 2.4 Table of Figures


## 2.0 Introduction

### 2.1 Objectives

### 2.1 Background


### 2.3 Preparation

a. TARGET Application: 

Identify an application to use as target application. I used attached target.7z- It is a laravel application.

## 3.0 How to setup and use code

<coming>

## 4.0 Conclusion


## 6.0 References


## 7.0 Versions
###Version 1.0
16 May 2026:
Release to Production of Medium to High Complexity Application, running on Azure Kubernetes service, with functionalities that include:

- Content Management Service

- database backend

- Authentication and Authorisation

- Entity Service for CRUD operations

- Uses <b>Ansible</b> script to setup vm/s

- Its Azure MySQL flexible Database setup with Azure Private DNS is accessed by this Azure Kubernetes hosted application via Private Endpoint - highly secure internal connection

- uses self signed https certificate on frontend

Please navigate to url in chrome browser to see outcome:

- https://staging.systematicdefence.tech

Note: It uses a paypal sandbox instance, i.e. paypal cannot be logged into via real user to make payment.

![Azure Kubernetes Cluster Screenshot](./images/azure-kubernetes-app.jpeg)

#### Version 1.01
19 May 2026 09:35 AM: Added license, and target application and instructions on setup sections in Readme.md

#### Version 1.02
19 May 2026 10:22 AM: Added ansible-script.yml

