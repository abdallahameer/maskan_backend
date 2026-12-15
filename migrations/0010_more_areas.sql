-- More areas for the three cities. Safe to run more than once:
-- an area that already exists for its city is skipped.
-- (One simple INSERT per area: D1 limits long UNION ALL chains.)

-- الخرطوم
INSERT INTO areas (city_id, name) SELECT id, 'الصحافة' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الصحافة');
INSERT INTO areas (city_id, name) SELECT id, 'جبرة' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'جبرة');
INSERT INTO areas (city_id, name) SELECT id, 'الديوم' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الديوم');
INSERT INTO areas (city_id, name) SELECT id, 'السجانة' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'السجانة');
INSERT INTO areas (city_id, name) SELECT id, 'الجريف' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الجريف');
INSERT INTO areas (city_id, name) SELECT id, 'الكلاكلة' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الكلاكلة');
INSERT INTO areas (city_id, name) SELECT id, 'بري' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'بري');
INSERT INTO areas (city_id, name) SELECT id, 'الخرطوم 2' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الخرطوم 2');
INSERT INTO areas (city_id, name) SELECT id, 'الخرطوم 3' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الخرطوم 3');
INSERT INTO areas (city_id, name) SELECT id, 'الأزهري' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الأزهري');
INSERT INTO areas (city_id, name) SELECT id, 'مايو' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'مايو');
INSERT INTO areas (city_id, name) SELECT id, 'عد حسين' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'عد حسين');
INSERT INTO areas (city_id, name) SELECT id, 'البراري' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'البراري');
INSERT INTO areas (city_id, name) SELECT id, 'امتداد ناصر' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'امتداد ناصر');
INSERT INTO areas (city_id, name) SELECT id, 'الأندلس' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الأندلس');
INSERT INTO areas (city_id, name) SELECT id, 'السوق العربي' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'السوق العربي');
INSERT INTO areas (city_id, name) SELECT id, 'الشجرة' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الشجرة');
INSERT INTO areas (city_id, name) SELECT id, 'جبل أولياء' FROM cities WHERE name = 'الخرطوم' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'جبل أولياء');

-- الخرطوم بحري
INSERT INTO areas (city_id, name) SELECT id, 'الصافية' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الصافية');
INSERT INTO areas (city_id, name) SELECT id, 'الكدرو' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الكدرو');
INSERT INTO areas (city_id, name) SELECT id, 'الحلفاية' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الحلفاية');
INSERT INTO areas (city_id, name) SELECT id, 'الدروشاب' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الدروشاب');
INSERT INTO areas (city_id, name) SELECT id, 'حلة حمد' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'حلة حمد');
INSERT INTO areas (city_id, name) SELECT id, 'حلة خوجلي' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'حلة خوجلي');
INSERT INTO areas (city_id, name) SELECT id, 'حلة كوكو' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'حلة كوكو');
INSERT INTO areas (city_id, name) SELECT id, 'الشعبية' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الشعبية');
INSERT INTO areas (city_id, name) SELECT id, 'كوبر' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'كوبر');
INSERT INTO areas (city_id, name) SELECT id, 'المزاد' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'المزاد');
INSERT INTO areas (city_id, name) SELECT id, 'الدناقلة' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الدناقلة');
INSERT INTO areas (city_id, name) SELECT id, 'المغتربين' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'المغتربين');
INSERT INTO areas (city_id, name) SELECT id, 'الأملاك' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الأملاك');
INSERT INTO areas (city_id, name) SELECT id, 'الحاج يوسف' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الحاج يوسف');
INSERT INTO areas (city_id, name) SELECT id, 'الخوجلاب' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الخوجلاب');
INSERT INTO areas (city_id, name) SELECT id, 'القادسية' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'القادسية');
INSERT INTO areas (city_id, name) SELECT id, 'العزبة' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'العزبة');
INSERT INTO areas (city_id, name) SELECT id, 'حجر العسل' FROM cities WHERE name = 'الخرطوم بحري' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'حجر العسل');

-- أم درمان
INSERT INTO areas (city_id, name) SELECT id, 'أمبدة' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'أمبدة');
INSERT INTO areas (city_id, name) SELECT id, 'كرري' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'كرري');
INSERT INTO areas (city_id, name) SELECT id, 'الفتيحاب' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الفتيحاب');
INSERT INTO areas (city_id, name) SELECT id, 'بيت المال' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'بيت المال');
INSERT INTO areas (city_id, name) SELECT id, 'ود نوباوي' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'ود نوباوي');
INSERT INTO areas (city_id, name) SELECT id, 'الملازمين' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الملازمين');
INSERT INTO areas (city_id, name) SELECT id, 'الهجرة' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الهجرة');
INSERT INTO areas (city_id, name) SELECT id, 'العباسية' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'العباسية');
INSERT INTO areas (city_id, name) SELECT id, 'المهدية' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'المهدية');
INSERT INTO areas (city_id, name) SELECT id, 'حي العرب' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'حي العرب');
INSERT INTO areas (city_id, name) SELECT id, 'العرضة' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'العرضة');
INSERT INTO areas (city_id, name) SELECT id, 'الحتانة' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الحتانة');
INSERT INTO areas (city_id, name) SELECT id, 'المسالمة' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'المسالمة');
INSERT INTO areas (city_id, name) SELECT id, 'ود البنا' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'ود البنا');
INSERT INTO areas (city_id, name) SELECT id, 'الهاشماب' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'الهاشماب');
INSERT INTO areas (city_id, name) SELECT id, 'حي الأمراء' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'حي الأمراء');
INSERT INTO areas (city_id, name) SELECT id, 'أبو سعد' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'أبو سعد');
INSERT INTO areas (city_id, name) SELECT id, 'بانت' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'بانت');
INSERT INTO areas (city_id, name) SELECT id, 'دار السلام' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'دار السلام');
INSERT INTO areas (city_id, name) SELECT id, 'خور أبو عنجة' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'خور أبو عنجة');
INSERT INTO areas (city_id, name) SELECT id, 'القماير' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'القماير');
INSERT INTO areas (city_id, name) SELECT id, 'المهندسين' FROM cities WHERE name = 'أم درمان' AND NOT EXISTS (SELECT 1 FROM areas WHERE city_id = cities.id AND name = 'المهندسين');