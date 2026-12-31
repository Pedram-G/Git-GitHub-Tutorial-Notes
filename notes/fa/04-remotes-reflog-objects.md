<div dir="rtl" lang="fa">

# ریموت، ری‌لاگ و آبجکت‌های گیت

## ریموت

</div>

```bash
git remote add origin <url>
git push -u origin main          # پوش اول؛ آپ‌استریم تنظیم می‌شود
git push
git push origin --delete <branch>
git fetch origin                 # فقط دانلود، بدون ادغام
git merge origin/main            # ادغام دستی تغییرات دریافتی
git pull                         # دریافت + ادغام
```

<div dir="rtl" lang="fa">

دستور fetch فقط شاخه‌های ردیابی ریموت مثل `origin/main` را به‌روز می‌کند و
شاخه محلی شما دست‌نخورده می‌ماند تا خودتان مرج یا ری‌بیس کنید.

## ری‌لاگ

تاریخچه جابه‌جایی HEAD و رفرنس‌ها؛ ابزار نجات کامیت‌های گمشده. ورودی‌ها
پس از مدتی منقضی می‌شوند (پیش‌فرض ۹۰ روز).

</div>

```bash
git reflog
git show 'HEAD@{1}'
git log -g
```

<div dir="rtl" lang="fa">

## آبجکت‌های گیت

چهار نوع آبجکت: **blob** محتوای فایل، **tree** فهرست یک پوشه، **commit**
عکس لحظه‌ای و فراداده و والد، و **annotated tag**.

</div>

```bash
git cat-file -t <hash>          # نوع آبجکت
git cat-file -p <hash>          # محتوای آبجکت
git cat-file -p 'HEAD^{tree}'   # تری کامیت فعلی
```

<div dir="rtl" lang="fa">

آبجکت‌ها در `.git/objects/` هستند و پوشه `pack/` در ریپازیتوری‌های واقعی
خالی نیست؛ فایل‌های پک را نگه می‌دارد.

</div>
