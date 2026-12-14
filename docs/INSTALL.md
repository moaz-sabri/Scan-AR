# التثبيت

## 1. تشغيل محلي بدون Docker (SQLite)

```bash
composer install
npm ci && npm run build
printf 'APP_DEBUG=true\nDB_DRIVER=sqlite\nDB_PATH=storage/db/dev.sqlite\n' > .env
php -S 127.0.0.1:8000 -t public public/index.php
```

## 2. ملف `.env`

| المفتاح | الشرح |
|---|---|
| `APP_ENV` / `APP_DEBUG` | على الخادم: `production` و `false` |
| `APP_KEY` | سلسلة عشوائية طويلة: `php -r "echo bin2hex(random_bytes(32));"` |
| `APP_URL` | عنوان موقعك الكامل بدون `/` في آخره |
| `DB_*` | بيانات قاعدة البيانات (غيّر كلمات المرور الافتراضية) |
| `REDIS_HOST` | اتركه فارغاً إذا ما عندك Redis |

الشرح الكامل لباقي المفاتيح في `.env.example`.

## 3. النشر على استضافة PHP

```bash
composer install --no-dev -o
npm ci
npm run package      # ينتج release/*.zip
```

1. ارفع الـ zip وفكّه على الخادم.
2. اجعل جذر الدومين مجلد `public/`.
3. انسخ `.env.example` إلى `.env` وعدّله.
4. اجعل `storage/` و `public/uploads/` قابلين للكتابة.
5. فعّل HTTPS.

## 4. التحديث

خذ نسخة احتياطية من القاعدة و `.env` و `public/uploads/` قبل فك النسخة الجديدة.
إذا تغيّر `database/schema.sql` لا يوجد ترحيل تلقائي: اقرأ ملاحظات الإصدار.

## تسجيل الدخول والمزامنة

خدمة الدخول الرسمية **خاصة**، وتعمل عبر الموقع الرسمي للمشروع فقط، وحزمتها `private/ms-connect` **غير مرفقة** بهذا المستودع.
اترك قيم `MS_*` كما هي: بدونها لا يوجد تسجيل دخول ولا مزامنة، والأجزاء التي لا تحتاج حساباً تبقى تعمل.
لنسختك الشخصية أنت حر في بناء نظام دخول خاص بك (نقطة البداية: `app/Services/AuthService.php`).

## الاختبارات

```bash
npm test
php tests/php/run.php
```
