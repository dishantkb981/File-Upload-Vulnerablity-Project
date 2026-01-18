# Screenshot Placeholder

This directory is for storing evidence screenshots during file upload vulnerability testing.

## Naming Convention

Use the following naming convention for screenshots:

```
01_upload_form.png              - Initial file upload form
02_upload_request.png           - Burp Suite/proxy request
03_successful_upload.png        - Upload success response
04_file_location.png            - Uploaded file location
05_code_execution.png           - Command execution proof
06_system_info.png              - System information output
07_database_access.png          - Database credentials
08_shell_access.png             - Interactive shell
09_privilege_escalation.png     - Privilege escalation proof
10_additional_evidence.png      - Additional findings
```

## Screenshot Guidelines

### What to Capture

1. **Upload Form**
   - Full page with URL visible
   - Form fields and parameters
   - Any client-side validation messages

2. **Upload Request**
   - Complete HTTP request in Burp Suite/proxy
   - Headers and body
   - Filename and Content-Type

3. **Upload Response**
   - Server response
   - Success/error messages
   - File location if revealed

4. **File Location**
   - Browser showing uploaded file URL
   - Directory listing if accessible

5. **Code Execution**
   - Command input
   - Command output
   - System response

6. **System Information**
   - Operating system details
   - Current user
   - File permissions
   - Directory contents

### Best Practices

- **Include Timestamps**: Show date/time in screenshots
- **Show Full Context**: Include URL bar and full response
- **Redact Sensitive Data**: Remove production passwords, but document in notes
- **High Quality**: Use PNG format, clear and readable
- **Sequential Order**: Follow logical attack progression
- **Annotate**: Add arrows or highlights to important elements

### Tools for Screenshots

**Windows**:
- Snipping Tool (Win + Shift + S)
- Snip & Sketch
- ShareX (advanced)

**Linux**:
- Flameshot
- GNOME Screenshot
- Spectacle (KDE)

**Cross-Platform**:
- Firefox/Chrome DevTools (F12)
- Burp Suite screenshot feature
- OBS Studio for video capture

### Metadata to Include

For each screenshot, document:
```
Filename: 05_code_execution.png
Date/Time: 2026-01-10 14:30:00
Test: Remote Code Execution
Command: whoami
Result: www-data
Notes: Confirmed RCE as web server user
```

## Security Considerations

⚠️ **IMPORTANT**: Screenshots may contain sensitive information:
- Do not share publicly
- Store securely
- Encrypt if necessary
- Delete after report completion (per policy)
- Follow data retention guidelines

## Example Directory Structure After Testing

```
screenshots/
├── 01_upload_form.png
├── 02_burp_request.png
├── 03_success_response.png
├── 04_file_path.png
├── 05_code_exec_whoami.png
├── 06_code_exec_id.png
├── 07_system_uname.png
├── 08_config_file.png
├── 09_db_credentials.png
├── 10_web_shell_gui.png
└── metadata.txt
```

---

Place all testing evidence screenshots in this directory.
