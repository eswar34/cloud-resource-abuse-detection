# Cloud Resource Abuse Detection (SOC | Bash)

## 📌 Overview
This project simulates a **cloud security monitoring use case** where
unexpected or excessive **cloud resource creation events** may indicate
credential compromise, insider abuse, or misconfigured automation.

The script analyzes cloud activity logs to identify users creating
multiple resource types or resources across regions.

---

## 🔍 Detection Use Case
- Detects suspicious cloud resource creation
- Identifies abnormal user behavior
- Flags potential cloud abuse or compromise
- Mimics CSPM / Cloud SOC detection logic

---

## 📂 Input File

### `cloud_events.log`
Example format:
2025-05-10 userA EC2_CREATE us-east-1
2025-05-10 userA EC2_CREATE us-east-1
2025-05-10 userB S3_CREATE us-west-2
2025-05-10 userA IAM_CREATE us-east-1

yaml
Copy code

---

## ⚙️ Detection Logic
1. Extract cloud user identities from the log
2. For each user:
   - Identify unique resource types created
   - Identify regions involved
3. Flag users who:
   - Create multiple resource types, or
   - Exceed a defined activity threshold

---

## ▶️ Usage

Make the script executable:
```bash
chmod +x cloud_resource_detection.sh
Run the script:

bash
Copy code
./cloud_resource_detection.sh
🧰 Tools Used
bash

grep

awk

sort

uniq

wc

🛡️ Industry Relevance
This project demonstrates:

Cloud activity monitoring

Detection of resource abuse

User behavior analysis in cloud environments

Foundations of CSPM and cloud SOC operations

Bash scripting for security automation

🚨 Disclaimer
This project is for educational and defensive security purposes only.
All cloud events, users, and regions are simulated.
