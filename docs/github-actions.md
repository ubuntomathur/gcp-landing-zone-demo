# GitHub Actions — is repo mein kya hota hai

Bahut simple hai. Is repo mein ek **robot** laga hai (GitHub Actions).
Jab bhi `terraform/` folder mein naya code push hota hai, robot khud
yeh 3 check karta hai aur result batata hai:

| Step | Kaam | Matlab |
|------|------|--------|
| 1 | `terraform fmt -check` | Code ki formatting sahi hai? Spacing galat to fail |
| 2 | `terraform init -backend=false` | Zaroori cheezein taiyaar karo (bina kisi asli account ke) |
| 3 | `terraform validate` | Code sahi likha hai ya galti hai? |

## Result kahan dekhe?

Repo ke upar **Actions** tab par click karo → sabse upar wali run kholo:

- **Hara tick (✓)** = sab check pass, code sahi hai
- **Laal cross (✗)** = kuch galat hai, usi run mein kholkar dekho kis step par ruka

## Workflow file kahan hai?

`.github/workflows/terraform-ci.yml` — yahi robot ki parchi hai.
Ismein 3 cheezein yaad rakho:

- `on:` = kab jaage (yahan: jab terraform code push ho)
- `runs-on:` = kahan chale (GitHub ki Ubuntu machine)
- `steps:` = ek ke baad ek kya-kya kare

Dhyaan do: yeh sirf **check** karta hai — `plan` ya `apply` kabhi nahi
chalta, koi asli GCP resource nahi banta, koi paisa nahi lagta.
