# 🛡️ Identity Threat Management: Automated Brute-Force Response

A robust Identity and Access Management (IAM) security project focused on detecting and automatically neutralizing brute-force attacks within Microsoft Entra ID (Azure AD) using Microsoft Sentinel and Azure Logic Apps. 🚀

## 📝 Project Overview
This project implements a complete Security Operations Center (SOC) lifecycle: **Visibility ➡️ Detection ➡️ Simulation ➡️ Automated Response.**

By integrating cloud-native security tools, I created a "kill switch" that triggers the moment a high-velocity authentication attack is detected, protecting the organization's identity perimeter in real-time. ⚡

## 🛠️ Technology & Tools
- **🆔 Identity Provider:** Microsoft Entra ID 
- **🔍 SIEM/SOAR:** Microsoft Sentinel
- **🤖 Automation:** Azure Logic Apps (Playbooks)
- **🔌 APIs:** Microsoft Graph API
- **🐚 Scripting:** PowerShell (Attack Simulation)
- **📊 Logging:** Log Analytics Workspace (KQL)
- **💬 Communications:** Microsoft Teams (Adaptive Cards)

## 🏗️ Project Phases

### 1. Visibility & Ingestion 📥
Connected Entra ID Diagnostic Settings to a Log Analytics Workspace to stream Sign-in and Audit logs into Microsoft Sentinel. This established the telemetry foundation required for monitoring.

### 2. Threat Simulation 🧪
Developed a PowerShell script using the Microsoft Graph PowerShell Client ID to loop dozens of failed authentication attempts against a test account. This successfully triggered "Smart Lockout" (Error 50053) and generated the necessary log volume for detection.

### 3. Detection Engineering 🧠
Configured a Kusto Query Language (KQL) Analytics Rule in the Microsoft Defender portal. The rule monitors for clusters of failed logins and maps entities to ensure the compromised identity is passed to the automation engine.

### 4. Automated Remediation (SOAR) 🦾
Built an Azure Logic App Playbook with a Managed Identity authorized via Graph API. Upon an incident trigger, the playbook:
- **🚫 Revokes** all active refresh tokens and sign-in sessions.
- **🔒 Disables** the user account in Entra ID.
- **📢 Notifies** the Security Team via an Adaptive Card in Microsoft Teams.

## 🏆 Outcome & Importance
The final result is a zero-touch security pipeline. When the brute-force attack was launched, the system detected the threat and neutralized the account within seconds—well before a human analyst could have manually responded. ✅

**Why this matters:**
- **📉 Reduces MTTR (Mean Time to Remediate):** Automation handles the immediate threat, allowing the SOC team to focus on root cause analysis.
- **🛡️ Identity-First Security:** In a cloud-first world, identity is the new perimeter. This project proves how to defend that perimeter using scalable, API-driven responses.
- **⚙️ Operational Efficiency:** Using Logic Apps for automated containment prevents "alert fatigue" and ensures a consistent security posture.
