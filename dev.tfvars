environment          = "dev"
vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]
instances_per_subnet = 2        # فك الـ comment (اختياري، الـ default بيعمل نفس الحاجة)
ami_id               = "ami-05b026c6eac63e77b"

region        = "eu-north-1"
azs           = ["eu-north-1a", "eu-north-1b"]
instance_type = "t3.micro"