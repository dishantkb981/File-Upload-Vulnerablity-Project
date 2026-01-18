# 🚀 Quick Start Guide - File Upload Vulnerability Assessment

## ⚡ 5-Minute Setup

### Step 1: Verify Installation
```powershell
# Check Python
python --version

# Should show Python 3.8 or higher
```

### Step 2: Install Dependencies
```powershell
cd "File Upload Vulnerability Assessment\tests"
pip install requests termcolor colorama
```

### Step 3: Run Your First Test

#### Option A: Help Menu
```powershell
python upload_tests.py --help
```

#### Option B: Test Against Sample Target
```powershell
# Example (replace with actual target URL)
python upload_tests.py -u http://example.com/upload.php -f ../payloads/webshells/php/simple_shell.php
```

---

## 📁 What's Included

### ✅ Created Successfully

**Web Shells (5 files)**:
- ✓ `simple_shell.php` - Basic command execution shell
- ✓ `advanced_shell.php` - Full-featured GUI shell (9KB)
- ✓ `shell.php.jpg` - Double extension bypass
- ✓ `shell.phtml` - Alternative extension bypass
- ✓ `shell_nullbyte.php%00.jpg` - Null byte injection

**Polyglot Files (7 files)**:
- ✓ `gif_php_polyglot.php` - GIF + PHP
- ✓ `jpeg_php_polyglot.php` - JPEG + PHP
- ✓ `png_php_polyglot.php` - PNG + PHP
- ✓ `polyglot_generator.py` - Generate custom polyglots
- ✓ Generated: `shell.gif.php`, `shell.jpg.php`, `shell.png.php`

**Reverse Shells (2 files)**:
- ✓ `reverse_shell.py` - Python reverse shell
- ✓ `reverse_shell.sh` - Bash reverse shell

**Testing Tools (3 files)**:
- ✓ `upload_tests.py` - Automated testing suite (15KB)
- ✓ `interactive_tester.py` - Interactive testing mode (5KB)
- ✓ `requirements.txt` - Python dependencies

**Documentation (2 files)**:
- ✓ `usage_guide.md` - Complete usage guide (11KB)
- ✓ `risk_analysis.md` - Risk assessment guide (13KB)

**Automation (2 files)**:
- ✓ `setup.sh` - Quick setup script
- ✓ `test_runner.sh` - Main test runner

**Reports (1 file)**:
- ✓ `testing_checklist.md` - Comprehensive testing checklist

---

## 🎯 Common Use Cases

### Use Case 1: Quick Vulnerability Scan
```powershell
cd tests
python upload_tests.py -u http://target.com/upload.php -f ../payloads/webshells/php/simple_shell.php
```

### Use Case 2: Test Multiple Bypass Techniques
```powershell
# The automated script tests:
# ✓ Direct upload
# ✓ Double extension (.php.jpg)
# ✓ Case manipulation (.PHP, .PhP)
# ✓ Alternative extensions (.phtml, .php5)
# ✓ Null byte injection (.php%00.jpg)
# ✓ MIME type bypass
# ✓ .htaccess upload
```

### Use Case 3: Test Polyglot Files
```powershell
python upload_tests.py -u http://target.com/upload.php `
  -f ../payloads/webshells/php/simple_shell.php `
  -p ../payloads/polyglots/gif_php_polyglot.php
```

### Use Case 4: Interactive Testing
```powershell
cd tests
python interactive_tester.py
```

### Use Case 5: Generate Custom Polyglots
```powershell
cd payloads\polyglots
python polyglot_generator.py
```

---

## 📊 Expected Output

### Successful Test Run
```
╔═══════════════════════════════════════════════════════════════╗
   File Upload Vulnerability Testing Suite v2.0
   Target: http://target.com/upload.php
╚═══════════════════════════════════════════════════════════════╝

[*] Starting comprehensive upload tests...

[SUCCESS] Direct Upload Test
  └─ File 'simple_shell.php' uploaded successfully (Status: 200)

[SUCCESS] Double Extension Test
  └─ Uploaded with filename: simple_shell.php.jpg

...

╔═══════════════════════════════════════════════════════════════╗
                        TEST SUMMARY
╚═══════════════════════════════════════════════════════════════╝
✓ Successful Tests: 5
✗ Failed Tests: 2
⚠ Errors: 0
```

---

## 🔍 Verify Installation

Run this command to verify everything is working:

```powershell
cd "File Upload Vulnerability Assessment"

# Check Python
python --version

# Check dependencies
python -c "import requests; print('requests OK')"

# Check script
python tests\upload_tests.py --help
```

Expected output:
```
Python 3.x.x
requests OK
usage: upload_tests.py [-h] -u URL -f FILE [-p POLYGLOT] [--param PARAM] [-o OUTPUT]
```

---

## 🎓 Learning Path

1. **Read Documentation**:
   - Start with: `docs/usage_guide.md`
   - Risk analysis: `docs/risk_analysis.md`

2. **Understand Payloads**:
   - Simple shell: `payloads/webshells/php/simple_shell.php`
   - Advanced shell: `payloads/webshells/php/advanced_shell.php`

3. **Practice Testing**:
   - Set up a local test environment (DVWA, WebGoat)
   - Run automated tests
   - Try manual techniques

4. **Generate Reports**:
   - Use checklist: `reports/templates/testing_checklist.md`
   - Review main README for report guidance

---

## ⚠️ Important Notes

### Before Testing
- ✅ Get written authorization
- ✅ Define scope clearly
- ✅ Understand legal implications
- ✅ Have emergency contacts ready

### During Testing
- ✅ Document everything
- ✅ Take screenshots
- ✅ Save HTTP requests/responses
- ✅ Note successful techniques

### After Testing
- ✅ Clean up uploaded files
- ✅ Generate professional report
- ✅ Report findings responsibly
- ✅ Follow disclosure guidelines

---

## 🛠️ Troubleshooting

### Issue: "Module not found"
**Solution**:
```powershell
pip install requests termcolor colorama
```

### Issue: "No such file or directory"
**Solution**:
```powershell
# Make sure you're in the right directory
cd "File Upload Vulnerability Assessment"
cd tests
```

### Issue: "Connection error"
**Solution**:
- Check target URL is correct
- Verify network connectivity
- Check if WAF is blocking requests
- Try from different IP/network

---

## 📞 Next Steps

1. **Read Full Documentation**: Check `README.md`
2. **Review Usage Guide**: See `docs/usage_guide.md`
3. **Understand Risks**: Read `docs/risk_analysis.md`
4. **Practice Safely**: Use authorized test environments
5. **Report Professionally**: Use provided templates

---

## ✅ Quick Checklist

- [ ] Python 3.8+ installed
- [ ] Dependencies installed (requests, termcolor, colorama)
- [ ] Project structure verified
- [ ] Test script runs successfully
- [ ] Documentation reviewed
- [ ] Authorization obtained (for real testing)
- [ ] Scope defined
- [ ] Emergency contacts identified

---

## 🔐 Legal Reminder

**ONLY USE WITH AUTHORIZATION**

This toolkit is for:
- ✅ Authorized penetration testing
- ✅ Security research
- ✅ Educational purposes

This toolkit is NOT for:
- ❌ Unauthorized access
- ❌ Illegal activities
- ❌ Malicious purposes

**You are responsible for your actions.**

---

## 📝 Summary

You now have a complete file upload vulnerability testing framework with:

- **15+ Payloads**: Web shells, polyglots, reverse shells
- **Automated Testing**: Python-based test suite
- **Interactive Mode**: Manual testing interface
- **Documentation**: 25KB+ of guides and resources
- **Report Templates**: Professional security reports

**Ready to test? Get authorization first!**

---

**Version**: 1.0  
**Last Updated**: January 2026  
**Status**: ✅ Fully Functional
