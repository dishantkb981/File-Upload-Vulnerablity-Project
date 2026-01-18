# 🚀 HOW TO RUN - Simple Guide

## Step-by-Step Instructions

### ⚠️ IMPORTANT FIRST
**This tool is for AUTHORIZED TESTING ONLY!**
You MUST have written permission to test any website.

---

## 🎯 Option 1: Quick Demo (No Target Needed)

### Test the tools work without a real target:

```powershell
# 1. Open PowerShell in the project folder (you're already here!)

# 2. Test the automated tool:
cd tests
python upload_tests.py --help

# 3. Generate polyglot files:
cd ..\payloads\polyglots
python polyglot_generator.py

# 4. Go back to main folder:
cd ..\..
```

---

## 🎯 Option 2: Test Against a REAL Target

### ⚠️ ONLY DO THIS IF YOU HAVE AUTHORIZATION!

```powershell
# 1. Make sure you're in the project folder
cd "c:\Users\Admin\Desktop\File Upload Vulnerability Assessment"

# 2. Go to tests folder
cd tests

# 3. Run the test (REPLACE THE URL WITH YOUR AUTHORIZED TARGET):
python upload_tests.py -u http://YOUR-TARGET-URL/upload.php -f ..\payloads\webshells\php\simple_shell.php

# Example (DO NOT USE without permission):
# python upload_tests.py -u http://example.com/upload.php -f ..\payloads\webshells\php\simple_shell.php
```

---

## 🎯 Option 3: Interactive Testing

This gives you a menu to choose what to test:

```powershell
# 1. Go to tests folder
cd tests

# 2. Run interactive mode
python interactive_tester.py

# 3. Follow the prompts:
#    - Enter target URL (e.g., http://example.com/upload.php)
#    - Enter payload path (e.g., ../payloads/webshells/php/simple_shell.php)
#    - Choose what test to run from the menu
```

---

## 📚 What Each Tool Does

### 1. **upload_tests.py** (Automated Testing)
- Tests 8 different bypass techniques automatically
- Saves results to JSON file
- Shows success/failure for each technique

**Usage:**
```powershell
python upload_tests.py -u <TARGET_URL> -f <PAYLOAD_FILE>
```

### 2. **interactive_tester.py** (Manual Testing)
- Menu-driven interface
- You pick which test to run
- Good for learning or specific testing

**Usage:**
```powershell
python interactive_tester.py
```

### 3. **polyglot_generator.py** (Create Polyglots)
- Generates image+code hybrid files
- Creates GIF, JPEG, and PNG polyglots
- Useful for bypassing image validation

**Usage:**
```powershell
cd payloads\polyglots
python polyglot_generator.py
```

---

## 🔍 Example: Complete Testing Workflow

### Scenario: You want to test http://testsite.com/upload.php

```powershell
# Step 1: Navigate to project
cd "c:\Users\Admin\Desktop\File Upload Vulnerability Assessment"

# Step 2: Go to tests folder
cd tests

# Step 3: Run automated tests
python upload_tests.py -u http://testsite.com/upload.php -f ..\payloads\webshells\php\simple_shell.php

# Step 4: Check results
# Look in: ..\results\test_results_*.json
cd ..\results
dir *.json

# Step 5: View the results file
Get-Content (Get-ChildItem test_results_*.json | Sort-Object LastWriteTime -Descending | Select-Object -First 1).Name
```

---

## 🎓 Practice Safely First

### Set up a local test environment:

**Option A: Use DVWA (Damn Vulnerable Web Application)**
```powershell
# Download and install DVWA locally
# URL: https://github.com/digininja/DVWA
# Then test against: http://localhost/dvwa/vulnerabilities/upload/
```

**Option B: Use WebGoat**
```powershell
# Download WebGoat for practice
# URL: https://owasp.org/www-project-webgoat/
```

---

## ❓ Troubleshooting

### "Python is not recognized"
```powershell
# Install Python first:
# Go to: https://www.python.org/downloads/
# Download and install Python 3.8 or higher
# Make sure to check "Add Python to PATH" during installation
```

### "Module not found"
```powershell
# Install required packages:
pip install requests termcolor colorama
```

### "Target URL not responding"
```powershell
# Make sure:
# 1. The URL is correct
# 2. The website is accessible
# 3. You have internet connection
# 4. You're using the correct upload endpoint
```

---

## 🎯 Quick Command Reference

| What You Want | Command |
|---------------|---------|
| **Test automatically** | `python tests\upload_tests.py -u <URL> -f <PAYLOAD>` |
| **Test interactively** | `python tests\interactive_tester.py` |
| **Generate polyglots** | `python payloads\polyglots\polyglot_generator.py` |
| **See help** | `python tests\upload_tests.py --help` |
| **Check results** | `dir results\*.json` |

---

## 📖 Learn More

- **Full Documentation**: Open `README.md`
- **Quick Start**: Open `QUICKSTART.md`
- **Detailed Guide**: Open `docs\usage_guide.md`

---

## ⚠️ FINAL REMINDER

**NEVER test websites without permission!**

✅ Get written authorization  
✅ Use only on authorized targets  
✅ Practice on local test environments  
✅ Follow responsible disclosure  

❌ Don't test without permission  
❌ Don't test production sites without authorization  
❌ Don't cause damage or access data  

---

## 🆘 Still Need Help?

1. Read the full README.md
2. Try the Quick Start (QUICKSTART.md)
3. Test locally with DVWA first
4. Make sure Python and dependencies are installed

---

**Ready to start? Run this command to test the tool works:**

```powershell
cd tests
python upload_tests.py --help
```

This will show you if everything is installed correctly!
