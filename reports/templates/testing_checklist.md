# File Upload Security Testing Checklist

**Application**: ___________________________  
**Tester**: ___________________________  
**Date**: ___________________________

---

## Pre-Testing

- [ ] Obtained written authorization
- [ ] Scope defined and agreed
- [ ] Target URLs documented
- [ ] Backup of application taken
- [ ] Emergency contact identified

---

## Reconnaissance

### Upload Functionality Identification

- [ ] Located all file upload forms
- [ ] Identified upload parameter names
- [ ] Documented upload URLs
- [ ] Checked for multiple upload endpoints
- [ ] Identified authentication requirements

### Client-Side Analysis

- [ ] Viewed page source
- [ ] Analyzed JavaScript validation
- [ ] Identified file type restrictions
- [ ] Checked file size limits
- [ ] Documented allowed extensions

---

## Extension-Based Tests

### Direct Upload

- [ ] Uploaded .php file directly
- [ ] Uploaded .jsp file
- [ ] Uploaded .aspx file
- [ ] Uploaded .sh file
- [ ] Uploaded .py file

**Result**: ________________  
**Evidence**: ________________

### Double Extension

- [ ] Tested .php.jpg
- [ ] Tested .php.png
- [ ] Tested .php.gif
- [ ] Tested .jsp.jpg
- [ ] Tested .aspx.jpg

**Result**: ________________  
**Evidence**: ________________

### Alternative Extensions

- [ ] Tested .phtml
- [ ] Tested .php3
- [ ] Tested .php4
- [ ] Tested .php5
- [ ] Tested .pht
- [ ] Tested .phps
- [ ] Tested .phar

**Result**: ________________  
**Evidence**: ________________

### Case Manipulation

- [ ] Tested .PHP
- [ ] Tested .PhP
- [ ] Tested .pHp
- [ ] Tested .Php

**Result**: ________________  
**Evidence**: ________________

### Null Byte Injection

- [ ] Tested .php%00.jpg
- [ ] Tested .php\x00.jpg
- [ ] Tested .jsp%00.jpg
- [ ] Tested .aspx%00.jpg

**Result**: ________________  
**Evidence**: ________________

---

## Content-Based Tests

### MIME Type Manipulation

- [ ] Uploaded PHP with image/jpeg MIME
- [ ] Uploaded PHP with image/png MIME
- [ ] Uploaded PHP with image/gif MIME
- [ ] Uploaded PHP with application/octet-stream

**Result**: ________________  
**Evidence**: ________________

### Magic Byte Bypass

- [ ] Created GIF-PHP polyglot
- [ ] Created JPEG-PHP polyglot
- [ ] Created PNG-PHP polyglot
- [ ] Tested polyglot uploads

**Result**: ________________  
**Evidence**: ________________

### Content-Type Header

- [ ] Modified Content-Type in request
- [ ] Tested with conflicting headers
- [ ] Verified server behavior

**Result**: ________________  
**Evidence**: ________________

---

## Configuration File Uploads

- [ ] Uploaded .htaccess file
- [ ] Uploaded web.config file
- [ ] Uploaded .user.ini file
- [ ] Tested configuration execution

**Result**: ________________  
**Evidence**: ________________

---

## Path Manipulation

- [ ] Tested directory traversal (../)
- [ ] Tested absolute paths
- [ ] Tested path encoding (%2e%2e%2f)
- [ ] Tested Windows paths (..\\)

**Result**: ________________  
**Evidence**: ________________

---

## Special Files

### SVG Upload

- [ ] Uploaded SVG with JavaScript
- [ ] Tested XSS via SVG
- [ ] Checked CSP headers

**Result**: ________________  
**Evidence**: ________________

### Archive Files

- [ ] Uploaded ZIP file
- [ ] Tested zip slip vulnerability
- [ ] Tested automatic extraction

**Result**: ________________  
**Evidence**: ________________

---

## Post-Upload Verification

### File Location Discovery

- [ ] Identified upload directory
- [ ] Checked if files publicly accessible
- [ ] Tested direct URL access
- [ ] Documented file path pattern

**Location**: ________________  
**Accessible**: Yes / No

### Code Execution

- [ ] Accessed uploaded PHP file
- [ ] Executed test command (whoami)
- [ ] Verified code execution
- [ ] Captured output

**Executable**: Yes / No  
**Evidence**: ________________

### Persistence

- [ ] Verified file remains after upload
- [ ] Checked file permissions
- [ ] Tested file deletion
- [ ] Verified backup/logs

**Persistent**: Yes / No

---

## Advanced Exploitation

### Web Shell Upload

- [ ] Uploaded functional web shell
- [ ] Tested command execution
- [ ] Demonstrated system access
- [ ] Captured screenshots

**Shell Type**: ________________  
**Access Level**: ________________

### Reverse Shell

- [ ] Set up listener
- [ ] Uploaded reverse shell payload
- [ ] Established connection
- [ ] Interactive shell obtained

**Success**: Yes / No  
**Shell Type**: ________________

### Privilege Escalation

- [ ] Enumerated current privileges
- [ ] Checked sudo permissions
- [ ] Identified escalation vectors
- [ ] Tested privilege escalation

**Current User**: ________________  
**Escalation Possible**: Yes / No

---

## Data Exposure

- [ ] Accessed config files
- [ ] Read database credentials
- [ ] Enumerated file system
- [ ] Identified sensitive data

**Data Found**: ________________  
**Severity**: ________________

---

## Defense Mechanisms

### Validation Present

- [ ] Extension validation
- [ ] MIME type validation
- [ ] File size validation
- [ ] Content validation
- [ ] Magic byte checking

**Validation Bypassed**: Yes / No

### Security Controls

- [ ] WAF detected
- [ ] Rate limiting present
- [ ] Authentication required
- [ ] File scanning implemented
- [ ] Security headers set

**Controls Bypassed**: ________________

---

## Evidence Collection

### Screenshots

- [ ] Upload form
- [ ] Upload request (Burp/proxy)
- [ ] Successful upload response
- [ ] File location/path
- [ ] Code execution proof
- [ ] System information output

**Saved to**: results/screenshots/

### HTTP Traffic

- [ ] Captured upload request
- [ ] Captured upload response
- [ ] Saved to file

**Saved to**: ________________

### Logs

- [ ] Documented all tests
- [ ] Recorded timestamps
- [ ] Noted bypass techniques
- [ ] Captured error messages

---

## Impact Assessment

### Exploitability

- [ ] Unauthenticated exploitation
- [ ] Authenticated exploitation
- [ ] Requires user interaction
- [ ] Automated exploitation possible

**Rating**: ________________

### Impact

- [ ] Remote Code Execution achieved
- [ ] Database access obtained
- [ ] Sensitive data exposed
- [ ] System compromise possible
- [ ] Lateral movement possible

**Overall Impact**: ________________

### Risk Rating

- [ ] Critical (CVSS 9.0-10.0)
- [ ] High (CVSS 7.0-8.9)
- [ ] Medium (CVSS 4.0-6.9)
- [ ] Low (CVSS 0.1-3.9)

**CVSS Score**: ________________

---

## Remediation Verification

### Fixes Implemented

- [ ] Input validation added
- [ ] Content validation implemented
- [ ] Files moved outside webroot
- [ ] Random filenames used
- [ ] Download script implemented
- [ ] Security headers added
- [ ] WAF rules deployed

### Retest Results

- [ ] Direct upload blocked
- [ ] Bypass techniques blocked
- [ ] Polyglot files blocked
- [ ] Configuration files blocked
- [ ] Valid files work correctly

**Remediation Effective**: Yes / No

---

## Final Notes

### Successful Techniques

```
List all techniques that successfully bypassed controls:
1. ________________
2. ________________
3. ________________
```

### Failed Techniques

```
List techniques that were blocked:
1. ________________
2. ________________
3. ________________
```

### Recommendations

```
Key recommendations:
1. ________________
2. ________________
3. ________________
```

---

## Sign-Off

**Tester Signature**: ___________________________  
**Date**: ___________________________  

**Reviewer Signature**: ___________________________  
**Date**: ___________________________

---

**Status**: ☐ Draft ☐ Under Review ☐ Final  
**Classification**: CONFIDENTIAL
