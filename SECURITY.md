# الأمان

## الإبلاغ عن ثغرة

استخدم **Security ← Report a vulnerability** في المستودع، ولا تفتح issue عامة.

## قائمة ما قبل النشر

- [ ] جذر الدومين هو `public/` فقط، حتى لا ينكشف `.env`.
- [ ] `APP_DEBUG=false` و `APP_KEY` عشوائي و `APP_URL` هو عنوانك الحقيقي.
- [ ] كلمات مرور قاعدة البيانات غير الافتراضية.
- [ ] HTTPS و HSTS مفعّلان.
- [ ] شغّل `composer audit` و `npm audit` دورياً.
