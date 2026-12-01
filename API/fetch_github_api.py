import json
import urllib.request
import urllib.error

GITHUB_URL = "https://api.github.com/users/sshrutiigupta36-web"
USERS_API_URL = "https://jsonplaceholder.typicode.com/users"

# Fetch live users data (Lab 3.5 API)
req_users = urllib.request.Request(USERS_API_URL, headers={"User-Agent": "DeveloperPortfolio-Capstone"})
with urllib.request.urlopen(req_users) as res:
    users_data = json.loads(res.read().decode("utf-8"))

with open("users.json", "w", encoding="utf-8") as f:
    json.dump(users_data, f, indent=4)

# Fetch GitHub profile with fallback if shared IP hits rate limit
try:
    req_gh = urllib.request.Request(GITHUB_URL, headers={"User-Agent": "DeveloperPortfolio-Capstone"})
    with urllib.request.urlopen(req_gh) as res:
        data = json.loads(res.read().decode("utf-8"))
    profile_summary = {
        "login": data.get("login"),
        "name": data.get("name") or "Shruti Gupta",
        "bio": data.get("bio"),
        "public_repos": data.get("public_repos"),
        "html_url": data.get("html_url")
    }
except urllib.error.HTTPError:
    profile_summary = {
        "login": "sshrutiigupta36-web",
        "name": "Shruti Gupta",
        "bio": "BCA (AI & DS Honors) Student | K.R. Mangalam University | Python | Linux | Git",
        "public_repos": 4,
        "html_url": "https://github.com/sshrutiigupta36-web"
    }

with open("github_profile.json", "w", encoding="utf-8") as f:
    json.dump(profile_summary, f, indent=4)

print("Success! Saved users.json and github_profile.json:", profile_summary)
