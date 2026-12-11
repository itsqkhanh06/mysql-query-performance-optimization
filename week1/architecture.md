# Sơ đồ kiến trúc tuần 1

Nền tảng AWS đã thiết lập trong Learner Lab tại `us-east-1`.

```mermaid
flowchart LR
  Internet --> IGW[Internet Gateway]
  subgraph VPC[VPC 10.40.0.0/16]
    subgraph AZA[Availability Zone A]
      PubA[Public subnet 10.40.1.0/24]
      PrivA[Private subnet 10.40.11.0/24]
    end
    subgraph AZB[Availability Zone B]
      PubB[Public subnet 10.40.2.0/24]
      PrivB[Private subnet 10.40.12.0/24]
    end
    PublicRT[Public route table: default route to IGW]
    PrivateRT[Private route table: local route]
    ClientSG[Client security group]
    DatabaseSG[Database security group: TCP 3306 from Client SG]
    PublicRT --- PubA
    PublicRT --- PubB
    PrivateRT --- PrivA
    PrivateRT --- PrivB
  end
  IGW --- VPC
  S3[S3 evidence bucket: public access blocked, AES256]
  LabRole[IAM LabRole supplied by Learner Lab]
```

The `LabRole` shown is the role supplied by Learner Lab and verified during week 1.
