<div dir="rtl" lang="fa">

# مبانی و گردش کار روزانه

گیت یک سیستم کنترل نسخه است. وضعیت فایل‌ها:
تغییریافته ← استیج‌شده ← کامیت‌شده.

## تنظیم اولیه

</div>

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --list        # فهرست تنظیمات، نه فهرست نویسندگان
git init -b main
```

<div dir="rtl" lang="fa">

بدون `--global` تنظیم فقط برای همان ریپازیتوری اعمال می‌شود.

## گردش کار

</div>

```bash
git status -s
git add <file>           # یا git add .
git commit -m "message"
git commit -am "message" # فقط فایل‌های ردیابی‌شده؛ فایل جدید شامل نمی‌شود
git log --oneline --graph --decorate --all
git diff                 # تغییرات استیج‌نشده
git diff --staged        # تغییرات استیج‌شده
```

<div dir="rtl" lang="fa">

## برگرداندن تغییرات

</div>

```bash
git restore --staged <file>  # خروج از استیج، تغییرات می‌ماند
git restore <file>           # حذف تغییرات فایل
git commit --amend --no-edit # افزودن به کامیت قبلی (هش عوض می‌شود)
```

<div dir="rtl" lang="fa">

کامیت‌هایی را که دیگران دریافت کرده‌اند amend یا rebase نکنید.

## فایل gitignore.

الگوهای فایل‌هایی که نباید ردیابی شوند. فقط روی فایل‌های ردیابی‌نشده اثر
دارد؛ برای خارج‌کردن فایل کامیت‌شده از ردیابی (فایل روی دیسک می‌ماند):

</div>

```bash
git rm --cached <file>
git commit -m "Stop tracking <file>"
```

<div dir="rtl" lang="fa">

## کلون

</div>

```bash
git clone <url>
git clone -b <branch> <url>
```

</div>
