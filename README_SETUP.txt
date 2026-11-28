
Загрузка более ранних сообщений…
unda yarat
Gulpari Chinese Academy platformasining onlayn ma’lumotlar bazasiga ulanadigan versiyasini tayyorladim.

Endi o‘qituvchi qo‘shgan testlar va o‘quvchilarning natijalarini Supabase bazasida saqlash imkoniyati bor. Buning uchun Supabase loyihasini yaratib, saytga ulash kerak.

Tayyor fayllar
1. Saytning asosiy kodi

HTML, CSS, JavaScript va Supabase integratsiyasi

index.html

2. Ma’lumotlar bazasi

Testlar, o‘quvchilar natijalari va o‘qituvchi ruxsatlari

setup_supabase.sql

3. O‘rnatish qo‘llanmasi

Bazani yaratish va saytga ulash bo‘yicha ko‘rsatmalar

README_SETUP.txt

Ma’lumotlar bazasini ulash
Supabase saytida bepul loyiha yarating.

SQL Editor bo‘limida setup_supabase.sql kodini ishga tushiring.

Authentication bo‘limida o‘quvchilar uchun Anonymous Sign-ins funksiyasini yoqing va o‘qituvchi uchun email-parolli hisob yarating.

O‘qituvchi hisobiga SQL ko‘rsatmasi bo‘yicha ruxsat bering.

Supabase loyihangizning Project URL va Publishable key qiymatlarini index.html fayliga joylashtiring.

Shundan so‘ng saytni internetga joylashtirsangiz, turli telefonlardan kirgan o‘quvchilarning natijalari yagona bazaga yoziladi. O‘qituvchi qo‘shgan testlar ham barcha qurilmalarda ko‘rinadi.

O‘qituvchi paroli endi HTML ichida saqlanmaydi — xavfsizroq kirish uchun Supabase Authentication ishlatiladi.

Hozirgi holat: kod va baza tuzilmasi tayyor, JavaScript sintaksisi tekshirilgan. Lekin Supabase hisobingizga ulanmagani uchun onlayn saqlash hali ishga tushmagan.

Keyingi qadam: Supabase loyihangizni yarating va menga Project URL hamda Publishable key qiymatlarini yuboring. Bular ochiq ulanish ma’lumotlari; maxfiy parol yoki service_role kalitini yubormang.


index.html
HTML

setup_supabase.sql
Код

README_SETUP.txt
Документ
vs code ochdim ishlatish uchun nima qilaman
VS Code ochgan bo‘lsangiz, endi Gulpari Chinese Academy saytini ishga tushiramiz. Quyidagi amallarni ketma-ket bajaring.

1. Sayt fayllarini VS Code'ga joylashtirish
Kompyuteringizda Gulpari-Academy nomli papka yarating.

Oldin tayyorlangan uchta faylni shu papkaga joylashtiring:

index.html

setup_supabase.sql

README_SETUP.txt

VS Code dasturida File → Open Folder ni bosing.

Gulpari-Academy papkasini tanlang.

Gulpari-Academy

index.html

setup_supabase.sql

README_SETUP.txt

2. Live Server o‘rnatish
Rapid LiveServer - Visual Studio Marketplace
VS Code chap tomonidagi Extensions tugmasini bosing (Ctrl + Shift + X).

Qidiruvga Live Server yozing.

Live Server — Ritwick Dey kengaytmasini o‘rnating.

3. Saytni ishga tushirish
index.html faylini oching.

Fayl ustida sichqonchaning o‘ng tugmasini bosing.

Open with Live Server ni tanlang.

Brauzerda taxminan quyidagi manzil ochiladi:

http://127.0.0.1:5500/index.html

Shunda saytning dizayni va sahifalari brauzerda ochilishi kerak.

4. Ma’lumotlar bazasini ulash
Bu qadamni bajarmasangiz, onlayn testlar va natijalarni umumiy bazada saqlash ishlamaydi.

Supabase Dashboard saytiga kiring.

New Project orqali yangi loyiha yarating.

SQL Editor bo‘limini oching.

setup_supabase.sql faylidagi kodni joylashtirib, Run tugmasini bosing.

Project Settings → API Keys bo‘limidan Project URL va Publishable key qiymatlarini oling.

index.html ichidagi tegishli konfiguratsiya qismiga joylashtiring.

O‘qituvchi hisobini yaratish va unga ruxsat berish uchun README_SETUP.txt dagi ko‘rsatmalarni ham bajaring.

5. Tekshirish
Sayt ochilgach, o‘quvchi sifatida kirib test yechib ko‘ring. Keyin o‘qituvchi hisobidan kirib, natija saqlanganini tekshiring.

Hozir birinchi uchta qadamni bajaring. VS Code'da index.html faylini Live Server orqali ochganingizda sayt chiqyaptimi yoki xatolik beryaptimi? Skrinshot yuborsangiz, aynan keyingi qadamni ko‘rsataman.

umumiy kodlar kerak

Обработка заняла 8s
Sizga Gulpari Chinese Academy platformasining barcha kodlarini bitta joyga jamlab berdim. Fayllar VS Code'da ishlatishga tayyor.

1. To‘liq sayt kodi — index.html

HTML + CSS + JavaScript, HSK testlari, o‘quvchi va o‘qituvchi paneli, uch tildagi interfeys.
Kodni yuklab olish

2. Ma’lumotlar bazasi — setup_supabase.sql

Testlar, o‘quvchi natijalari va o‘qituvchi ruxsatlarini saqlash uchun SQL kodi.
SQL kodini yuklab olish

3. O‘rnatish yo‘riqnomasi — README_SETUP.txt

Supabase bazasini ulash va o‘qituvchi hisobini sozlash.
Yo‘riqnomani yuklab olish

VS Code'da ishlatish
Uchala faylni bitta Gulpari-Academy papkasiga joylashtiring va index.html faylini Live Server yordamida oching.

Ma’lumotlar bazasini ulash uchun index.html ichidagi quyidagi qatorlarni toping:


const SUPABASE_URL = 'PASTE_SUPABASE_PROJECT_URL';
const SUPABASE_ANON_KEY = 'PASTE_SUPABASE_PUBLISHABLE_KEY';

Ularning o‘rniga Supabase loyihangizning URL manzili va publishable kalitini kiriting. setup_supabase.sql kodini Supabase SQL Editor'da ishga tushiring va yo‘riqnomadagi autentifikatsiya sozlamalarini bajaring.

Muhim: hozirgi versiyada onlayn baza hali ulanmagan. Supabase sozlangandan keyin o‘qituvchi qo‘shgan testlar va o‘quvchilar natijalari turli qurilmalarda umumiy bazada saqlanishi mumkin.


index.html
HTML

setup_supabase.sql
Код

README_SETUP.txt
Документ




GULPARI CHINESE ACADEMY — ONLAYN MA'LUMOTLAR BAZASI

1. https://supabase.com/dashboard saytidan yangi project oching.
2. SQL Editor'da setup_supabase.sql faylidagi SQL'ni ishga tushiring.
3. Authentication > Providers > Anonymous Sign-ins funksiyasini yoqing (o'quvchi faqat ismini kiritishi uchun).
4. Authentication > Users bo'limida o'qituvchi uchun email va parol bilan user yarating. pariteacher kabi sodda parol o'rniga kuchli parol tanlang.
5. Yaratilgan o'qituvchi user'ning UUID qiymatini olib SQL Editor'da quyidagini ishga tushiring:
   insert into public.teachers(user_id) values ('UUID_BU_YERGA');
6. Project Settings > API / Connect bo'limidan Project URL va publishable (yoki anon public) key oling.
7. index.html oxiriga yaqin SUPABASE_URL va SUPABASE_ANON_KEY qiymatlarini joylang. SERVICE_ROLE KEY'ni hech qachon qo'ymang.
8. index.html faylini Netlify, Vercel yoki GitHub Pages kabi HTTPS hostingga joylashtiring.
9. O'qituvchi email va parol bilan kiradi; o'quvchilar ism bilan kiradi. Testlar va natijalar barcha qurilmalarda bir xil bazada saqlanadi.

ESLATMA:
- Firebase/Supabase loyihasi sizning hisobingizda yaratilmaguncha haqiqiy masofaviy saqlash ishlamaydi.
- O'qituvchi paroli endi kodda saqlanmaydi.
- Built-in HSK savollari brauzer kodida, o'qituvchi qo'shgan testlar Supabase bazasida saqlanadi.
- O'quvchi javoblari brauzerda baholanadi; bu oddiy ta'lim platformasi uchun, yuqori xavfsizlikli imtihon uchun server-side baholash kerak.
- Student anonymous identity o'sha qurilmada saqlanadi; natijalar esa bazada qoladi.
- O'quvchining test oldidan tanlagan kayfiyati natija bilan saqlanadi va o'qituvchi panelida ko'rinadi. Mavjud Supabase bazasida SQL Editor'da bir marta quyidagini bajaring: `ALTER TABLE public.results ADD COLUMN IF NOT EXISTS mood text CHECK (mood IN ('excellent', 'good', 'bad'));`
- Agar xatolikda `Could not find the 'mood' column of 'results' in the schema cache` bo‘lsa, SQL Editor'da quyidagini ishga tushiring: `NOTIFY pgrst, 'reload schema';` Keyin 30-60 soniya kutib, saytdagi sahifani yangilang. Supabase ma'lumotlar bazasining jadvalida ustun yo‘q bo‘lsa, avval yuqoridagi `ALTER TABLE` buyrug‘ini bajaring.
