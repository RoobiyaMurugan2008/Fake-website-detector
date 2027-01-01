from urllib.parse import urlparse
import re


def check_website(url):
    if not url.startswith(("http://", "https://")):
        url = "https://" + url

    website = urlparse(url)
    domain = website.netloc.lower()

    if not domain or "." not in domain:
        print("Invalid website address")
        return

    reasons = []

    if "@" in url:
        reasons.append("The URL contains an @ symbol")

    ip_pattern = r"\d+\.\d+\.\d+\.\d+"
    if re.search(ip_pattern, domain):
        reasons.append("The address uses an IP number")

    if len(url) > 100:
        reasons.append("The URL is very long")

    if reasons:
        print("Result: Suspicious pattern found")
        for reason in reasons:
            print("-", reason)
    else:
        print("Result: No obvious suspicious pattern found")


url = input("Enter a website URL: ")
check_website(url)
