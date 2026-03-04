# infra/environments/dev/terraform.tfvars

# Thong tin chung
aws_region   = "us-east-1"
project_name = "CIS-Project-Nhom17"

# Thong tin Bao mat & Thong bao
alarm_email  = "thangluong220@gmail.com" # Email cua ban
db_password  = "ChangeMe123"          # Mat khau DB

# Cau hinh Auto-Remediation
dry_run_mode = "False"                   # "False" = Tu dong sua loi ngay lap tuc

# Danh sach IP duoc phep SSH (IP cong ty/nha rieng)
# Remediation se KHONG xoa rule neu source IP nam trong danh sach nay
whitelist_ips = [
  "14.161.22.10/32",  # IP Nha rieng (Vi du)
  "118.69.1.200/32",  # IP Cong ty (Vi du)
  "10.0.0.0/8"        # IP Noi bo VPC
]

# Lich chay Audit dinh ky (UTC time)
audit_schedule_expression = "cron(0 12 * * ? *)"