<div dir="rtl" lang="fa">

# استش، تگ و ایشو

## استش

تغییرات ناتمام را موقتاً کنار می‌گذارد، بدون کامیت. جدیدترین استش شماره صفر
است.

</div>

```bash
git stash push -m "message"
git stash push --include-untracked  # شامل فایل‌های ردیابی‌نشده
git stash push --keep-index         # استیج‌شده‌ها می‌مانند
git stash list
git stash show 'stash@{0}'
git stash apply 'stash@{0}'  # بازگردانی، ورودی استش می‌ماند
git stash pop 'stash@{0}'    # بازگردانی و حذف ورودی
git stash drop 'stash@{0}'
git stash branch <new-branch> 'stash@{0}'
```

<div dir="rtl" lang="fa">

شکل قدیمی `git stash save` منسوخ شده؛ از `push` استفاده کنید.

## تگ و ریلیز

</div>

```bash
git tag                                  # فهرست تگ‌ها
git tag v1.0.0                           # تگ سبک روی کامیت فعلی
git tag -a v1.1.0 -m "Release 1.1.0"     # تگ حاشیه‌دار (پیشنهادی)
git tag -a v1.0.0 -m "msg" <commit>      # تگ روی کامیت قدیمی‌تر
git show v1.1.0
git push origin v1.1.0                   # تگ‌ها خودکار پوش نمی‌شوند
git tag -d v1.0.0                        # حذف محلی
git push origin --delete v1.0.0          # حذف از ریموت
```

<div dir="rtl" lang="fa">

## بستن ایشو با پیام کامیت

در گیت‌هاب، کلمه‌هایی مثل `fixes` و `closes` و `resolves` همراه شماره ایشو،
وقتی کامیت به شاخه پیش‌فرض برسد ایشو را می‌بندند:

</div>

```bash
git commit -m "Fix index rendering, fixes #2"
```

</div>
