<div dir="rtl" lang="fa">

# شاخه‌ها، مرج و ری‌بیس

</div>

```bash
git branch                 # شاخه‌های محلی
git branch -a              # محلی + ریموت
git switch <branch>        # جابه‌جایی بین شاخه‌ها
git switch -c <new>        # ساخت و ورود به شاخه جدید
git switch -c <new> <start-point>
git branch -m <old> <new>  # تغییر نام
git branch -d <branch>     # حذف شاخه مرج‌شده
git branch -D <branch>     # حذف اجباری (کار مرج‌نشده از دست می‌رود)
```

<div dir="rtl" lang="fa">

## مرج

دستور مرج یک شاخه را در شاخه **فعلی** ادغام می‌کند؛ اول به شاخه مقصد بروید:

</div>

```bash
git switch main
git merge feature
```

<div dir="rtl" lang="fa">

- **فست‌فوروارد:** شاخه مقصد از زمان جداشدن شاخه جدید کامیت تازه‌ای ندارد؛
  فقط اشاره‌گر جلو می‌رود و کامیت مرج ساخته نمی‌شود.
- **مرج سه‌طرفه:** هر دو شاخه جلو رفته‌اند؛ گیت با کمک جد مشترک کامیت مرج
  می‌سازد.

## حل تعارض

ترتیب درست: مرج ← ویرایش فایل‌های متعارض و حذف نشانه‌های
`<<<<<<<` و `=======` و `>>>>>>>` ← افزودن به استیج ← کامیت برای تکمیل مرج.

</div>

```bash
git merge feature        # تعارض رخ می‌دهد
# فایل را ویرایش کنید
git add <resolved-file>
git commit
git merge --abort        # یا انصراف کامل از مرج
```

<div dir="rtl" lang="fa">

## ری‌بیس

پایه شاخه را جابه‌جا می‌کند و کامیت‌ها را روی مقصد بازپخش می‌کند:

</div>

```bash
git switch feature
git rebase main
git switch main
git merge feature
# هنگام تعارض:
git rebase --continue    # پس از حل تعارض
git rebase --skip        # ردشدن از کامیت متعارض
git rebase --abort       # بازگشت به حالت قبل
```

</div>
