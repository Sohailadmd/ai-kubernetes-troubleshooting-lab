# 🤖 AI-Assisted Kubernetes Troubleshooting Lab

## 📌 Overview

This project demonstrates an **AI-inspired automated troubleshooting system for Kubernetes** built on a single Ubuntu VM.

It combines:

* Kubernetes (local cluster)
* Prometheus Monitoring
* Grafana Visualization
* Automation via Cron
* Intelligent Failure Detection & Remediation

The system continuously monitors cluster health and **automatically resolves known failure patterns without human intervention**.

---

## 🚨 Business Problem

Modern environments face:

* ⏱ Slow troubleshooting (High MTTR)
* 🔥 Reactive operations (manual detection)
* 💸 High operational cost (human dependency)

---

## 💡 Solution

An **automated, intelligent operations model**:

* Detect failures within minutes
* Auto-remediate known issues
* Escalate complex problems with context

---

## 🏗️ Architecture

```mermaid
graph LR
    User --> Grafana
    Grafana --> Prometheus
    Prometheus --> K8s[Kubernetes Cluster]
    K8s --> App[Applications]
    VM[Ubuntu VM (Control Node)] --> K8s
    VM --> AI[AI Script]
    AI --> K8s
    Cron --> AI
```

---

## 🧩 Core Components

### 🖥️ Ubuntu VM (Control Node)

Single machine hosting:

* Kubernetes cluster (local)
* kubectl
* Helm
* AI script
* Cron scheduler

---

### ☸️ Kubernetes (Local Cluster)

* Runs application workloads
* Handles:

  * Deployments
  * Self-healing
  * Pod lifecycle

---

### 📦 Helm

* Used to deploy:

  * Prometheus
  * Grafana
  * Test applications

---

### 📊 Monitoring Stack

#### Prometheus

* Collects cluster metrics
* Tracks:

  * Pod status
  * Restart counts
  * Resource usage

#### Grafana

* Provides dashboards
* Visualizes cluster health

---

### 🤖 AI Script

* Scans cluster every 2 minutes
* Uses:

  * kubectl
  * logs & events
* Detects failures
* Applies automated fixes

---

## 🔁 Automation Flow

```bash
*/2 * * * * /home/azureuser/ai-check.sh >> /home/azureuser/ai.log 2>&1
```

---

## 💥 Failure Scenarios

### 🔴 ImagePullBackOff (Auto-Resolved)

**Cause:**

* Invalid container image

**Action:**

* Script detects issue
* Automatically fixes image

**Result:**

* Pod recovers without manual effort

---

### 🔴 CrashLoopBackOff (Detected Only)

**Cause:**

* Application crash

**Action:**

* Script collects logs and events

**Result:**

* Requires manual fix

---

## 📈 Key Metrics Monitored

* Pod status
* Container state
* Restart count
* Node health

---

## 🎯 Business Impact

* ⏱ ~2 min detection time
* 🤖 Reduced manual effort
* 🔁 Continuous monitoring
* 📊 Full cluster visibility

---

## 🚀 Outcome

* Faster troubleshooting
* Improved reliability
* Scalable automation approach

---

## 🧠 Note

This is an **AI-inspired system using rule-based automation**, not machine learning



## 👤 Author

Sohail Ahmed
