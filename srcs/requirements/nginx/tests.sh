docker exec -it nginx sh -c 'cat /var/log/nginx/modsecurity_audit.log'

# XSS :
    # event-handler injection
    curl -k -i "https://localhost:4443/?test=<svg/onload=alert(1)>"
    # reflected XSS-style payload|
    curl -k -i "https://localhost:4443/?q=<script>alert(1)</script>"
    # HTML attribute/event-based injection
    curl -k -i "https://localhost:4443/?x=<img src=x onerror=alert(1)>"

# SQL injection :
    # tautology pattern
    curl -k -i "https://localhost:4443/?id=1 OR 1=1"
    # UNION-based injection pattern
    curl -k -i "https://localhost:4443/?id=1 UNION SELECT 1,2,3"
    # quote-based authentication bypass pattern
    curl -k -i "https://localhost:4443/?user=admin' OR '1'='1"

# Local file inclusion / path traversal tests:
    # local file inclusion style payload
    curl -k -i "https://localhost:4443/?file=../../../../etc/passwd"
    # inclusion-style attack input
    curl -k -i "https://localhost:4443/?page=../etc/passwd"

# Command injection / RCE-style tests :
    # shell command pattern
    curl -k -i "https://localhost:4443/?cmd=cat /etc/passwd"
    # shell separator usage
    curl -k -i "https://localhost:4443/?ping=127.0.0.1; id"
    # RCE-style shell expansion input
    curl -k -i "https://localhost:4443/?exec=$(whoami)"

# SSTI-style tests
    # SSTI-style probing
    curl -k -i "https://localhost:4443/?name={{7*7}}"
    # template / expression injection style payload
    curl -k -i "https://localhost:4443/?name=${7*7}"

# Protocol / scanner-style tests
    # suspicious client signature
    curl -k -i -H "User-Agent: sqlmap" "https://localhost:4443/"
    # known offensive tool user-agent
    curl -k -i -H "User-Agent: nikto" "https://localhost:4443/"
