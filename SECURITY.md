# Security Policy

## Supported Versions

We actively support and provide security updates for the following versions:

| Version | Supported          |
| ------- | ------------------ |
| 1.0.x   | :white_check_mark: |
| < 1.0   | :x:                |

## Reporting a Vulnerability

If you discover a security vulnerability, please **DO NOT** open a public issue. Instead, report it privately using one of the following methods:

### Reporting Methods

1. **GitHub Security Advisory**: Use the "Security" tab in the repository and click "Report a vulnerability"
2. **Email**: Contact the maintainer directly

### What to Include

When reporting a security vulnerability, please include:

- Detailed description of the vulnerability
- Steps to reproduce the issue
- Potential impact and severity
- Suggested fix (if you have one)
- Your contact information for follow-up

### Response Time

We aim to respond to security reports within 48 hours and provide a fix within 30 days (depending on severity).

## Security Considerations

### Current Security Features

- **Input Validation**: All user inputs are validated before processing
- **URL Validation**: External URLs are validated before fetching
- **Error Handling**: Comprehensive error handling prevents information leakage
- **No Persistent Logs**: The tool doesn't store sensitive information

### Known Limitations

- **Internet Dependency**: Fetches data from public IMDb pages (public data)
- **File Permissions**: Requires appropriate file system permissions to modify MKV files
- **PowerShell Execution Policy**: May require adjusting PowerShell execution policy

### Best Practices

- Only run scripts from trusted sources
- Review script contents before execution
- Ensure MKV files are from legitimate sources
- Keep MKVToolNix tools updated
- Run antivirus scans regularly on downloaded files

## Security Updates

Security updates will be released as new versions and will be clearly marked in the CHANGELOG.md file.

## Acknowledgments

We appreciate security researchers and contributors who help keep this project secure.
