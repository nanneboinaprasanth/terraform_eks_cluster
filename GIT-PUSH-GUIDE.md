# How to Push This Repository to GitHub/GitLab

Complete guide to push your Terraform EKS infrastructure to a Git repository.

---

## 🚀 **Quick Steps (5 Minutes)**

### **Step 1: Create Repository on GitHub**

1. Go to **github.com**
2. Click **New Repository** (green button)
3. Enter name: `terraform-eks-cluster`
4. Choose visibility: **Private** (recommended)
5. Click **Create Repository**

GitHub will show you commands to push. Copy them!

---

### **Step 2: Setup Git Locally**

```cmd
REM Configure Git with your info
git config --global user.name "Your Name"
git config --global user.email "your.email@gmail.com"

REM Verify configuration
git config --global user.name
git config --global user.email
```

---

### **Step 3: Initialize Local Repository**

```cmd
REM Go to your project directory
cd d:\terrraformcreateseks

REM Initialize git
git init

REM Add all files
git add .

REM Create first commit
git commit -m "Initial commit: Terraform EKS cluster infrastructure"
```

---

### **Step 4: Connect to GitHub**

```cmd
REM Add remote repository (replace URL with YOUR GitHub URL)
git remote add origin https://github.com/YOUR_USERNAME/terraform-eks-cluster.git

REM Verify remote is set
git remote -v
```

---

### **Step 5: Push to GitHub**

```cmd
REM Push to main branch
git branch -M main
git push -u origin main

REM Enter your GitHub credentials
REM (GitHub username and Personal Access Token)
```

**Done!** Repository is now on GitHub! 🎉

---

## 🔐 **Authentication Methods**

### **Method 1: Personal Access Token (Recommended)**

**Step 1: Create Token on GitHub**
1. GitHub → Settings → Developer settings → Personal access tokens
2. Click "Generate new token"
3. Give it a name: `terraform-push`
4. Select scopes: `repo` (full control of private repositories)
5. Click "Generate token"
6. **Copy the token** (you won't see it again!)

**Step 2: Use Token for Push**
```cmd
git push -u origin main

REM When prompted:
Username: your-github-username
Password: paste-your-token-here
```

### **Method 2: SSH Key (Most Secure)**

**Step 1: Generate SSH Key**
```cmd
REM Generate new SSH key
ssh-keygen -t ed25519 -C "your.email@gmail.com"

REM Press Enter 3 times (uses default location)
REM Key saved at: C:\Users\YourName\.ssh\id_ed25519
```

**Step 2: Add to GitHub**
1. Copy public key:
```cmd
type C:\Users\YourName\.ssh\id_ed25519.pub
```

2. GitHub → Settings → SSH Keys → New SSH Key
3. Paste the public key
4. Click "Add SSH Key"

**Step 3: Use SSH for Remote**
```cmd
REM Remove old remote
git remote remove origin

REM Add SSH remote
git remote add origin git@github.com:YOUR_USERNAME/terraform-eks-cluster.git

REM Push
git push -u origin main
```

### **Method 3: Git Credential Manager (Easiest)**

```cmd
REM Windows automatically uses Credential Manager
REM First push will ask for GitHub login
REM Credentials are saved automatically

git push -u origin main
REM Opens browser to authenticate
```

---

## 📋 **Complete Step-by-Step Guide**

### **Prerequisite: Install Git**

```cmd
REM Check if Git is installed
git --version

REM If not installed, download from: https://git-scm.com/download/win
```

---

### **1️⃣ Configure Git**

```cmd
git config --global user.name "John Doe"
git config --global user.email "john@example.com"
git config --global --list
```

---

### **2️⃣ Navigate to Project**

```cmd
cd d:\terrraformcreateseks
```

---

### **3️⃣ Initialize Repository**

```cmd
REM Create .git folder
git init

REM Check status (should show untracked files)
git status
```

---

### **4️⃣ Create .gitignore**

```cmd
REM Create .gitignore file (if not already present)
type nul > .gitignore
```

Add to `.gitignore`:
```
# Terraform files
terraform.tfstate
terraform.tfstate.backup
terraform.tfstate.*.backup
*.tfstate
*.tfstate.*.backup
.terraform/
.terraform.lock.hcl
crash.log

# Sensitive files
terraform.tfvars
.env
*.pem
*.key

# IDE files
.vscode/
.idea/
*.swp

# OS files
.DS_Store
Thumbs.db

# Backups
backup/
*.backup
```

---

### **5️⃣ Stage Files**

```cmd
REM Add all files
git add .

REM Or add specific files
git add *.tf
git add *.tfvars.example

REM Check what's staged
git status
```

---

### **6️⃣ Create Initial Commit**

```cmd
git commit -m "Initial commit: Terraform EKS infrastructure

- VPC with public/private subnets
- EC2 bastion host
- EKS Kubernetes cluster
- Auto-scaling worker nodes
- S3 storage bucket
- Security groups and IAM roles
- Backend state management"
```

---

### **7️⃣ Create GitHub Repository**

1. Go to **https://github.com/new**
2. Enter repository name: `terraform-eks-cluster`
3. Description: `Terraform infrastructure for AWS EKS Kubernetes cluster`
4. Choose **Private** (recommended)
5. Click **Create Repository**

---

### **8️⃣ Add Remote URL**

GitHub shows something like:
```cmd
git remote add origin https://github.com/YOUR_USERNAME/terraform-eks-cluster.git
```

Copy and run it in your terminal.

---

### **9️⃣ Rename Branch**

```cmd
REM Rename to main (GitHub default)
git branch -M main
```

---

### **🔟 Push to GitHub**

```cmd
git push -u origin main
```

**First time:** GitHub asks for authentication
- Username: your-github-username
- Password: your-personal-access-token (NOT your GitHub password)

**Done!** Repository is now on GitHub! ✅

---

## 🔍 **Verify Push Succeeded**

### **Check in Command Line**

```cmd
git remote -v
```

Output should show:
```
origin  https://github.com/YOUR_USERNAME/terraform-eks-cluster.git (fetch)
origin  https://github.com/YOUR_USERNAME/terraform-eks-cluster.git (push)
```

### **Check on GitHub**

1. Go to your GitHub repository URL
2. Refresh the page
3. Should see all your files uploaded

---

## 📝 **Common Git Commands**

```cmd
REM Check status
git status

REM See commit history
git log --oneline

REM Stage changes
git add .
git add specific-file.tf

REM Create commit
git commit -m "Your message"

REM Push to GitHub
git push

REM Pull from GitHub
git pull

REM Create new branch
git checkout -b feature/new-feature

REM Switch branch
git checkout main

REM View branches
git branch -a

REM Delete branch
git branch -d feature/old-feature
```

---

## ⚠️ **IMPORTANT: Files to NOT Commit**

```
❌ DO NOT PUSH (add to .gitignore):
- terraform.tfvars (contains AWS credentials)
- terraform.tfstate (contains sensitive infrastructure data)
- *.pem (SSH private keys)
- .env files (environment variables)
- AWS credentials

✅ SAFE TO PUSH:
- *.tf files (Terraform code)
- terraform.tfvars.example (template, no real values)
- README.md (documentation)
- .gitignore (what NOT to commit)
```

---

## 🚨 **If You Accidentally Committed Secrets**

```cmd
REM Remove file from Git history
git rm --cached terraform.tfvars
git commit -m "Remove sensitive terraform.tfvars file"

REM Add to .gitignore
echo terraform.tfvars >> .gitignore
git add .gitignore
git commit -m "Add terraform.tfvars to .gitignore"

REM Push changes
git push origin main
```

---

## 🤝 **Working with Team**

### **Clone Repository**
```cmd
git clone https://github.com/YOUR_USERNAME/terraform-eks-cluster.git
cd terraform-eks-cluster
```

### **Pull Latest Changes**
```cmd
git pull origin main
```

### **Create Feature Branch**
```cmd
git checkout -b feature/add-monitoring

REM Make changes...

git add .
git commit -m "Add CloudWatch monitoring"
git push origin feature/add-monitoring
```

### **Create Pull Request**
1. Go to GitHub repository
2. Click "Pull requests" tab
3. Click "New pull request"
4. Select your feature branch
5. Add description
6. Click "Create pull request"
7. Team reviews and approves
8. Click "Merge pull request"

---

## 📊 **Example Workflow**

```cmd
REM 1. Clone repo (team member)
git clone https://github.com/company/terraform-eks.git

REM 2. Create feature branch
git checkout -b feature/add-rds-database

REM 3. Make changes
REM    (edit main.tf, variables.tf, etc.)

REM 4. Stage changes
git add .

REM 5. Commit with good message
git commit -m "Add RDS database to EKS cluster

- Create RDS subnet group
- Configure security groups
- Add database variables
- Update outputs"

REM 6. Push to GitHub
git push origin feature/add-rds-database

REM 7. Create pull request on GitHub
REM    (web interface)

REM 8. Team reviews and approves

REM 9. Merge on GitHub

REM 10. Pull merged changes locally
git pull origin main
```

---

## 🎯 **Best Practices**

### **Commit Messages**
```
❌ Bad:
git commit -m "fix"
git commit -m "update"

✅ Good:
git commit -m "Add EKS cluster with auto-scaling"
git commit -m "Fix security group ingress rules"
git commit -m "Update worker node instance type to c7i-flex.large"
```

### **Commit Frequency**
```
✅ Good: Small, logical commits
  - Each commit does one thing
  - Easy to revert if needed
  - Good for code review

❌ Bad: Large commits
  - Multiple unrelated changes
  - Hard to review
  - Hard to debug if something breaks
```

### **Branch Strategy**
```
main/master          (production ready)
├── develop          (integration branch)
├── feature/auth     (feature branches)
├── feature/api      (feature branches)
└── bugfix/security  (bug fix branches)
```

---

## 🔧 **Troubleshooting**

### **Error: "fatal: not a git repository"**
```cmd
REM Initialize git first
git init
```

### **Error: "Permission denied (publickey)"**
```cmd
REM Setup SSH key (see SSH section above)
REM Or use HTTPS with Personal Access Token
```

### **Error: "fatal: refusing to merge unrelated histories"**
```cmd
REM When pulling for first time
git pull origin main --allow-unrelated-histories
```

### **Error: "Your branch is ahead of origin/main"**
```cmd
REM Push your commits
git push origin main
```

### **Want to undo last commit**
```cmd
REM Undo commit but keep changes
git reset --soft HEAD~1

REM Undo commit and discard changes
git reset --hard HEAD~1
```

---

## ✅ **After Successful Push**

**Repository is now on GitHub!** 🎉

Next steps:
1. ✅ Share repository link with team
2. ✅ Add team members as collaborators
3. ✅ Set branch protection rules (require pull requests)
4. ✅ Enable GitHub Actions for CI/CD
5. ✅ Add documentation to README.md

---

## 📚 **Useful Resources**

- **GitHub Help:** https://docs.github.com/en/github
- **Git Documentation:** https://git-scm.com/doc
- **GitHub Desktop (GUI):** https://desktop.github.com/
- **Visual Studio Code Git:** Built-in Git support

---

## 🎯 **Quick Reference**

```cmd
REM Setup (first time only)
git config --global user.name "Your Name"
git config --global user.email "your@email.com"
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/user/repo.git
git branch -M main
git push -u origin main

REM Daily workflow
git status
git add .
git commit -m "Your message"
git push

REM Team collaboration
git pull origin main
git checkout -b feature/your-feature
git commit -m "Feature description"
git push origin feature/your-feature
REM Create pull request on GitHub
```

---

**Your Terraform repository is ready to push to GitHub!** 🚀
