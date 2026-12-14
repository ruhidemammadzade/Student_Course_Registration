# Student Course Registration – Tələbə Kurs Qeydiyyatı Verilənlər Bazası

## 1. Layihə haqqında

Bu layihə MySQL 8 istifadə edilərək hazırlanmış Tələbə Kurs Qeydiyyatı verilənlər bazası sistemidir.

Layihənin əsas məqsədi tələbələrin, kursların, müəllimlərin, fakültələrin və tələbələrin kurs qeydiyyatlarının idarə edilməsidir.

## 2. İstifadə olunan texnologiyalar

- MySQL 8
- SQL
- Git
- GitHub

## 3. Verilənlər bazasının strukturu

Verilənlər bazası 6 cədvəldən ibarətdir:

1. **Departments** – Fakültələrin adlarını və yerləşdiyi binaları saxlayır.
2. **Instructors** – Müəllimlərin məlumatlarını və aid olduqları fakültələri saxlayır.
3. **Students** – Tələbələrin məlumatlarını saxlayır.
4. **Student_Phones** – Tələbələrin telefon nömrələrini saxlayır.
5. **Courses** – Kursların adını, kodunu, kreditini, fakültəsini və müəllimini saxlayır.
6. **Enrollments** – Tələbələrin kurs qeydiyyatlarını, semestrləri və qiymətlərini saxlayır.

## 4. Layihə faylları

| Faylın adı | Təyinatı |
|---|---|
| schema.sql | Verilənlər bazasını və cədvəlləri yaradır. |
| data.sql | Cədvəllərə nümunə məlumatlar əlavə edir. |
| queries.sql | SQL sorğularını və verilənlər bazası əməliyyatlarını əhatə edir. |
| normalization.pdf | Verilənlər bazasının normallaşdırılma mərhələlərini izah edir. |
| er_diagram.png | Verilənlər bazasının strukturunu və cədvəllər arasındakı əlaqələri göstərir. |

## 5. Normallaşdırma

Verilənlər bazası aşağıdakı normal formalara uyğun hazırlanmışdır:

- Birinci Normal Forma (1NF)
- İkinci Normal Forma (2NF)
- Üçüncü Normal Forma (3NF)

## 6. Layihənin işə salınması

1. MySQL 8 proqramını açın.
2. `schema.sql` faylını icra edərək verilənlər bazasını və cədvəlləri yaradın.
3. `data.sql` faylını icra edərək cədvəllərə nümunə məlumatları əlavə edin.
4. `queries.sql` faylını icra edərək SQL sorğularını yoxlayın.

## 7. Layihə iştirakçıları

1. Ruhidə Məmmədzadə
2. Nuray Muradxanlı
3. Nicat Süleymanlı