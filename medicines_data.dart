class Medicine {
  final String nameAr, nameEn, category, price, usage, dosage, imageUrl;
  Medicine({
    required this.nameAr,
    required this.nameEn,
    required this.category,
    required this.price,
    required this.usage,
    required this.dosage,
    required this.imageUrl,
  });
}

final List<Medicine> allMedicines = [
  // ===== مسكنات وخافضات حرارة =====
  Medicine(nameAr: 'باراسيتامول', nameEn: 'Paracetamol', category: 'مسكنات', price: '25', usage: 'مسكن وخافض حرارة للصداع.', dosage: 'قرص كل 6 ساعات.', imageUrl: 'https://images.pexels.com/photos/3652097/pexels-photo-3652097.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'إيبوبروفين', nameEn: 'Ibuprofen', category: 'مسكنات', price: '35', usage: 'آلام المفاصل والعضلات.', dosage: 'قرص كل 8 ساعات بعد الأكل.', imageUrl: 'https://images.pexels.com/photos/3873178/pexels-photo-3873178.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'أسبرين', nameEn: 'Aspirin', category: 'مسكنات', price: '30', usage: 'مسكن ومضاد للتجلط.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3652097/pexels-photo-3652097.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'ديكلوفيناك', nameEn: 'Diclofenac', category: 'مسكنات', price: '40', usage: 'مسكن قوي.', dosage: 'قرص كل 8 ساعات.', imageUrl: 'https://images.pexels.com/photos/3683074/pexels-photo-3683074.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'تامول', nameEn: 'Tamol', category: 'مسكنات', price: '35', usage: 'مسكن وخافض حرارة.', dosage: 'قرص كل 6 ساعات.', imageUrl: 'https://images.pexels.com/photos/3652097/pexels-photo-3652097.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كتافلام', nameEn: 'Cataflam', category: 'مسكنات', price: '45', usage: 'مسكن قوي ومضاد للالتهاب.', dosage: 'قرص كل 8 ساعات.', imageUrl: 'https://images.pexels.com/photos/3683074/pexels-photo-3683074.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كونجستال', nameEn: 'Congestal', category: 'البرد والسخونة', price: '30', usage: 'علاج البرد والحمى.', dosage: 'قرص كل 8 ساعات.', imageUrl: 'https://images.pexels.com/photos/3652090/pexels-photo-3652090.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'ريستافيت فوار', nameEn: 'Restavit', category: 'البرد والسخونة', price: '35', usage: 'مسكن وخافض حرارة.', dosage: 'كيس فوار كل 8 ساعات.', imageUrl: 'https://images.pexels.com/photos/3735149/pexels-photo-3735149.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'باراسيتامول شراب أطفال', nameEn: 'Paracetamol Syrup', category: 'أطفال', price: '30', usage: 'خافض حرارة للأطفال.', dosage: '5 مل كل 6 ساعات.', imageUrl: 'https://images.pexels.com/photos/3652090/pexels-photo-3652090.jpeg?auto=compress&cs=tinysrgb&w=400'),

  // ===== مضادات حيوية =====
  Medicine(nameAr: 'أموكسيسيلين', nameEn: 'Amoxicillin', category: 'مضادات حيوية', price: '45', usage: 'التهابات الحلق والأذن والصدر.', dosage: 'قرص كل 8 ساعات.', imageUrl: 'https://images.pexels.com/photos/208512/pexels-photo-208512.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'أزيثرومايسين', nameEn: 'Azithromycin', category: 'مضادات حيوية', price: '70', usage: 'التهابات الجهاز التنفسي.', dosage: 'قرص يومياً لمدة 3-5 أيام.', imageUrl: 'https://images.pexels.com/photos/3873200/pexels-photo-3873200.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'سيبروفلوكساسين', nameEn: 'Ciprofloxacin', category: 'مضادات حيوية', price: '65', usage: 'التهابات المسالك البولية.', dosage: 'قرص كل 12 ساعة.', imageUrl: 'https://images.pexels.com/photos/4210605/pexels-photo-4210605.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'فلاجيل', nameEn: 'Flagyl', category: 'مضادات حيوية', price: '40', usage: 'التهابات الأمعاء والديدان.', dosage: 'قرص كل 8 ساعات.', imageUrl: 'https://images.pexels.com/photos/4210605/pexels-photo-4210605.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'أوجمنتين', nameEn: 'Augmentin', category: 'مضادات حيوية', price: '85', usage: 'مضاد حيوي واسع المجال.', dosage: 'قرص كل 12 ساعة.', imageUrl: 'https://images.pexels.com/photos/208512/pexels-photo-208512.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'سيفالكسين', nameEn: 'Cephalexin', category: 'مضادات حيوية', price: '60', usage: 'التهابات الجلد والمسالك.', dosage: 'كبسولة كل 8 ساعات.', imageUrl: 'https://images.pexels.com/photos/208512/pexels-photo-208512.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كلينداميسين', nameEn: 'Clindamycin', category: 'مضادات حيوية', price: '75', usage: 'التهابات الجلد والأسنان.', dosage: 'كبسولة كل 8 ساعات.', imageUrl: 'https://images.pexels.com/photos/208512/pexels-photo-208512.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'ميكونازول', nameEn: 'Miconazole', category: 'مضادات فطرية', price: '45', usage: 'الفطريات الجلدية.', dosage: 'دهنة مرتين يومياً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'فلوكونازول', nameEn: 'Fluconazole', category: 'مضادات فطرية', price: '75', usage: 'الفطريات المهبلية والفموية.', dosage: 'كبسولة يومياً.', imageUrl: 'https://images.pexels.com/photos/4210605/pexels-photo-4210605.jpeg?auto=compress&cs=tinysrgb&w=400'),

  // ===== ضغط =====
  Medicine(nameAr: 'كونكور', nameEn: 'Concor', category: 'الضغط', price: '45', usage: 'ارتفاع ضغط الدم.', dosage: 'قرص يومياً صباحاً.', imageUrl: 'https://images.pexels.com/photos/3873186/pexels-photo-3873186.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'أتينولول', nameEn: 'Atenolol', category: 'الضغط', price: '40', usage: 'ارتفاع ضغط الدم.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3873186/pexels-photo-3873186.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'إينالابريل', nameEn: 'Enalapril', category: 'الضغط', price: '50', usage: 'ارتفاع ضغط الدم.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3873186/pexels-photo-3873186.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كابوتين', nameEn: 'Capoten', category: 'الضغط', price: '55', usage: 'ارتفاع ضغط الدم.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3873186/pexels-photo-3873186.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كوزار', nameEn: 'Cozaar', category: 'الضغط', price: '65', usage: 'ارتفاع ضغط الدم.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3873186/pexels-photo-3873186.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'لوسيك', nameEn: 'Losec', category: 'المعدة', price: '55', usage: 'الحموضة والقرحة.', dosage: 'كبسولة قبل الفطار.', imageUrl: 'https://images.pexels.com/photos/3873186/pexels-photo-3873186.jpeg?auto=compress&cs=tinysrgb&w=400'),

  // ===== سكر =====
  Medicine(nameAr: 'جلوكوفاج', nameEn: 'Glucophage', category: 'السكر', price: '65', usage: 'تنظيم السكر.', dosage: 'قرص مرتين يومياً مع الأكل.', imageUrl: 'https://images.pexels.com/photos/3683071/pexels-photo-3683071.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'دياميكرون', nameEn: 'Diamicron', category: 'السكر', price: '60', usage: 'تنظيم السكر.', dosage: 'قرص قبل الأكل.', imageUrl: 'https://images.pexels.com/photos/3683071/pexels-photo-3683071.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'أماريل', nameEn: 'Amaryl', category: 'السكر', price: '55', usage: 'تنظيم السكر.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3683071/pexels-photo-3683071.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'لانتوس أنسولين', nameEn: 'Lantus Insulin', category: 'السكر', price: '300', usage: 'أنسولين طويل المفعول.', dosage: 'حقنة يومياً.', imageUrl: 'https://images.pexels.com/photos/3683071/pexels-photo-3683071.jpeg?auto=compress&cs=tinysrgb&w=400'),

  // ===== فيتامينات =====
  Medicine(nameAr: 'فيتامين سي', nameEn: 'Vitamin C', category: 'فيتامينات', price: '60', usage: 'تقوية المناعة.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3735149/pexels-photo-3735149.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'فيتامين د3', nameEn: 'Vitamin D3', category: 'فيتامينات', price: '80', usage: 'تقوية العظام والأسنان.', dosage: 'كبسولة يومياً.', imageUrl: 'https://images.pexels.com/photos/3652096/pexels-photo-3652096.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'فيتامين ب المركب', nameEn: 'Vitamin B Complex', category: 'فيتامينات', price: '55', usage: 'تعزيز الطاقة والأعصاب.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/1148609/pexels-photo-1148609.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'حديد', nameEn: 'Iron', category: 'فيتامينات', price: '60', usage: 'علاج فقر الدم.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/1148609/pexels-photo-1148609.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كالسيوم', nameEn: 'Calcium', category: 'فيتامينات', price: '70', usage: 'تقوية العظام.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'زنك', nameEn: 'Zinc', category: 'فيتامينات', price: '60', usage: 'تقوية المناعة.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/1148609/pexels-photo-1148609.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'أوميجا 3', nameEn: 'Omega 3', category: 'فيتامينات', price: '120', usage: 'صحة القلب والمفاصل.', dosage: 'كبسولة يومياً.', imageUrl: 'https://images.pexels.com/photos/1148609/pexels-photo-1148609.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'فوليك أسيد', nameEn: 'Folic Acid', category: 'فيتامينات', price: '30', usage: 'دعم الحمل.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/1148609/pexels-photo-1148609.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'سنتروم', nameEn: 'Centrum', category: 'فيتامينات', price: '150', usage: 'مكمل متعدد الفيتامينات.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/1148609/pexels-photo-1148609.jpeg?auto=compress&cs=tinysrgb&w=400'),

  // ===== العظام والمفاصل =====
  Medicine(nameAr: 'فولتارين جيل', nameEn: 'Voltaren', category: 'العظام', price: '65', usage: 'آلام المفاصل.', dosage: 'دهنة موضعية.', imageUrl: 'https://images.pexels.com/photos/3683074/pexels-photo-3683074.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'فولتارين 50', nameEn: 'Voltaren 50', category: 'العظام', price: '60', usage: 'آلام العظام والمفاصل.', dosage: 'قرص كل 8 ساعات.', imageUrl: 'https://images.pexels.com/photos/3683074/pexels-photo-3683074.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'موبيج', nameEn: 'Mobic', category: 'العظام', price: '70', usage: 'آلام العظام والخشونة.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3683074/pexels-photo-3683074.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'جلوكوزامين', nameEn: 'Glucosamine', category: 'العظام', price: '150', usage: 'خشونة المفاصل.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3873141/pexels-photo-3873141.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كوندرويتين', nameEn: 'Chondroitin', category: 'العظام', price: '140', usage: 'خشونة الركبة.', dosage: 'قرص مرتين يومياً.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كالترات', nameEn: 'Caltrate', category: 'العظام', price: '85', usage: 'الكالسيوم وفيتامين د.', dosage: 'قرص مرتين يومياً.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'ريباريل جيل', nameEn: 'Reparil', category: 'العظام', price: '75', usage: 'الكدمات والمفاصل.', dosage: 'دهنة موضعية.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'ميثوكاربامول', nameEn: 'Methocarbamol', category: 'العظام', price: '45', usage: 'شد العضلات.', dosage: 'قرص مرتين يومياً.', imageUrl: 'https://images.pexels.com/photos/3683074/pexels-photo-3683074.jpeg?auto=compress&cs=tinysrgb&w=400'),

  // ===== العناية والجمال =====
  Medicine(nameAr: 'كريم مرطب', nameEn: 'Moisturizer', category: 'العناية والجمال', price: '85', usage: 'ترطيب البشرة.', dosage: 'دهنة صباحاً ومساءً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'واقي شمس', nameEn: 'Sunscreen', category: 'العناية والجمال', price: '120', usage: 'حماية من الشمس.', dosage: 'قبل الخروج بـ 15 دقيقة.', imageUrl: 'https://images.pexels.com/photos/5069607/pexels-photo-5069607.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'موبيروسين', nameEn: 'Mupirocin', category: 'جلدية', price: '65', usage: 'التهابات الجلد البكتيرية.', dosage: 'دهنة 3 مرات يومياً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'بيوتين', nameEn: 'Biotin', category: 'العناية والجمال', price: '90', usage: 'تقوية الشعر والأظافر.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/1148609/pexels-photo-1148609.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'مينوكسيديل', nameEn: 'Minoxidil', category: 'العناية والجمال', price: '120', usage: 'علاج تساقط الشعر.', dosage: 'بخة مرتين يومياً.', imageUrl: 'https://images.pexels.com/photos/4202325/pexels-photo-4202325.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'فيناسترايد', nameEn: 'Finasteride', category: 'العناية والجمال', price: '150', usage: 'علاج تساقط الشعر.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3652097/pexels-photo-3652097.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كريم فيتامين E', nameEn: 'Vitamin E Cream', category: 'العناية والجمال', price: '70', usage: 'ترطيب البشرة.', dosage: 'دهنة صباحاً ومساءً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'غسول للبشرة الدهنية', nameEn: 'Face Wash', category: 'العناية والجمال', price: '65', usage: 'تنظيف البشرة.', dosage: 'صباحاً ومساءً.', imageUrl: 'https://images.pexels.com/photos/4202325/pexels-photo-4202325.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'شامبو مضاد للقشرة', nameEn: 'Anti-Dandruff Shampoo', category: 'العناية والجمال', price: '75', usage: 'علاج قشرة الرأس.', dosage: 'مرتين أسبوعياً.', imageUrl: 'https://images.pexels.com/photos/4202325/pexels-photo-4202325.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كريم إزالة الشعر', nameEn: 'Depilatory Cream', category: 'العناية والجمال', price: '50', usage: 'إزالة الشعر الزائد.', dosage: 'يُترك 5-10 دقائق.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'مضاد تعرق', nameEn: 'Antiperspirant', category: 'العناية والجمال', price: '80', usage: 'فرط التعرق.', dosage: 'يُدهن مساءً.', imageUrl: 'https://images.pexels.com/photos/4202325/pexels-photo-4202325.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'ريتينول كريم', nameEn: 'Retinol Cream', category: 'العناية والجمال', price: '160', usage: 'مضاد للشيخوخة.', dosage: 'دهنة ليلاً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'سيروم نياسيناميد', nameEn: 'Niacinamide Serum', category: 'العناية والجمال', price: '150', usage: 'تفتيح البشرة.', dosage: '2-3 قطرات يومياً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'سيروم هيالورونيك', nameEn: 'Hyaluronic Serum', category: 'العناية والجمال', price: '170', usage: 'ترطيب عميق.', dosage: 'قطرات صباحاً ومساءً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  // ===== جهاز هضمي ومعدة =====
Medicine(nameAr: 'أوميبرازول', nameEn: 'Omeprazole', category: 'المعدة', price: '55', usage: 'الحموضة والقرحة.', dosage: 'كبسولة قبل الفطار.', imageUrl: 'https://images.pexels.com/photos/3873186/pexels-photo-3873186.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'زنتاك', nameEn: 'Zantac', category: 'المعدة', price: '50', usage: 'الحموضة والقرحة.', dosage: 'قرص مساءً.', imageUrl: 'https://images.pexels.com/photos/3873186/pexels-photo-3873186.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'موتيليوم', nameEn: 'Motilium', category: 'المعدة', price: '55', usage: 'الغثيان والقيء.', dosage: 'قرص قبل الأكل.', imageUrl: 'https://images.pexels.com/photos/3873141/pexels-photo-3873141.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'دوسباتالين', nameEn: 'Duspatalin', category: 'القولون', price: '70', usage: 'تقلصات القولون العصبي.', dosage: 'كبسولة مرتين يومياً.', imageUrl: 'https://images.pexels.com/photos/3873141/pexels-photo-3873141.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'كولونا', nameEn: 'Colona', category: 'القولون', price: '65', usage: 'تقلصات القولون.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3873141/pexels-photo-3873141.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'سبازموفيج', nameEn: 'Spasmofig', category: 'القولون', price: '50', usage: 'مضاد للتقلصات.', dosage: 'قرص عند الحاجة.', imageUrl: 'https://images.pexels.com/photos/3873141/pexels-photo-3873141.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'ميبيفيرين', nameEn: 'Mebeverine', category: 'القولون', price: '85', usage: 'تقلصات القولون العصبي.', dosage: 'قرص قبل الأكل.', imageUrl: 'https://images.pexels.com/photos/3873141/pexels-photo-3873141.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'سيميثيكون', nameEn: 'Simethicone', category: 'المعدة', price: '45', usage: 'غازات وانتفاخ البطن.', dosage: 'حسب العمر.', imageUrl: 'https://images.pexels.com/photos/3873141/pexels-photo-3873141.jpeg?auto=compress&cs=tinysrgb&w=400'),

// ===== إسهال وجفاف =====
Medicine(nameAr: 'انتروجرمينا', nameEn: 'Enterogermina', category: 'الإسهال', price: '35', usage: 'الإسهال والنزلات المعوية.', dosage: 'قرص كل 8 ساعات.', imageUrl: 'https://images.pexels.com/photos/3873141/pexels-photo-3873141.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'إيموديوم', nameEn: 'Imodium', category: 'الإسهال', price: '45', usage: 'الإسهال الحاد.', dosage: 'قرص بعد كل إسهال.', imageUrl: 'https://images.pexels.com/photos/3873141/pexels-photo-3873141.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'لاكتولوز', nameEn: 'Lactulose', category: 'الإسهال', price: '50', usage: 'علاج الإمساك.', dosage: '5-10 مل يومياً.', imageUrl: 'https://images.pexels.com/photos/3873141/pexels-photo-3873141.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'محلول معالجة الجفاف', nameEn: 'ORS', category: 'الإسهال', price: '15', usage: 'الجفاف الناتج عن الإسهال.', dosage: 'كيس على لتر ماء.', imageUrl: 'https://images.pexels.com/photos/3873141/pexels-photo-3873141.jpeg?auto=compress&cs=tinysrgb&w=400'),

// ===== حساسية =====
Medicine(nameAr: 'زيرتك', nameEn: 'Zyrtec', category: 'الحساسية', price: '45', usage: 'حساسية الجلد والأنف.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3652097/pexels-photo-3652097.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'كلاريتين', nameEn: 'Claritin', category: 'الحساسية', price: '60', usage: 'حساسية الأنف والجلد.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3652097/pexels-photo-3652097.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'لوراتادين', nameEn: 'Loratadine', category: 'الحساسية', price: '45', usage: 'حساسية الأنف والجلد.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3652097/pexels-photo-3652097.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'فيكسوفينادين', nameEn: 'Fexofenadine', category: 'الحساسية', price: '85', usage: 'حساسية الأنف والشرى.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3652097/pexels-photo-3652097.jpeg?auto=compress&cs=tinysrgb&w=400'),

// ===== جهاز تنفسي =====
Medicine(nameAr: 'سالبوتامول', nameEn: 'Salbutamol', category: 'الجهاز التنفسي', price: '70', usage: 'الربو وضيق التنفس.', dosage: 'بخة عند الحاجة.', imageUrl: 'https://images.pexels.com/photos/3873200/pexels-photo-3873200.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'برونزيك', nameEn: 'Bronchick', category: 'الجهاز التنفسي', price: '40', usage: 'الكحة والبلغم.', dosage: 'قرص كل 8 ساعات.', imageUrl: 'https://images.pexels.com/photos/3873200/pexels-photo-3873200.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'فينتولين إسبراي', nameEn: 'Ventolin Spray', category: 'الجهاز التنفسي', price: '80', usage: 'الربو وضيق التنفس.', dosage: 'بخة عند الحاجة.', imageUrl: 'https://images.pexels.com/photos/3873200/pexels-photo-3873200.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'بيكلوميتازون', nameEn: 'Beclomethasone', category: 'الجهاز التنفسي', price: '85', usage: 'الربو.', dosage: 'بخة حسب الطبيب.', imageUrl: 'https://images.pexels.com/photos/3873200/pexels-photo-3873200.jpeg?auto=compress&cs=tinysrgb&w=400'),

// ===== أنف وأذن =====
Medicine(nameAr: 'أوتريفين بخاخ أنف', nameEn: 'Otrivin Nasal', category: 'أنف وأذن وحنجرة', price: '35', usage: 'انسداد الأنف.', dosage: 'بخة كل 12 ساعة.', imageUrl: 'https://images.pexels.com/photos/3873141/pexels-photo-3873141.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'فلوتيكازون بخاخ أنف', nameEn: 'Fluticasone Nasal', category: 'أنف وأذن وحنجرة', price: '130', usage: 'حساسية الأنف والجيوب.', dosage: 'بخة في كل فتحة أنف.', imageUrl: 'https://images.pexels.com/photos/3873141/pexels-photo-3873141.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'محلول ملحي للأنف', nameEn: 'Saline Nasal Spray', category: 'أنف وأذن وحنجرة', price: '35', usage: 'تنظيف الأنف.', dosage: 'بخة عند الحاجة.', imageUrl: 'https://images.pexels.com/photos/3873141/pexels-photo-3873141.jpeg?auto=compress&cs=tinysrgb&w=400'),

// ===== عيون =====
Medicine(nameAr: 'دموع صناعية', nameEn: 'Artificial Tears', category: 'عيون', price: '60', usage: 'جفاف العين.', dosage: 'قطرة عند الحاجة.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'توبريكس قطرة', nameEn: 'Tobrex Drops', category: 'عيون', price: '45', usage: 'التهابات العين البكتيرية.', dosage: 'نقطة كل 4 ساعات.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'أوفلوكساسين قطرة', nameEn: 'Ofloxacin Drops', category: 'عيون', price: '55', usage: 'التهابات العين البكتيرية.', dosage: 'قطرة كل 4 ساعات.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'بريدنيزولون قطرة عين', nameEn: 'Prednisolone Drops', category: 'عيون', price: '55', usage: 'التهابات العين التحسسية.', dosage: 'قطرة 3-4 مرات يومياً.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'تتراسيكلين مرهم عين', nameEn: 'Tetracycline Eye Oint', category: 'عيون', price: '35', usage: 'التهابات العين الجرثومية.', dosage: 'دهنة مرتين يومياً.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
Medicine(nameAr: 'قطرة احمرار العين', nameEn: 'Redness Relief Drops', category: 'عيون', price: '55', usage: 'احمرار العين المؤقت.', dosage: '1-2 قطرة عند الحاجة.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
  // ===== جلدية =====
  Medicine(nameAr: 'كريم مرطب للبشرة', nameEn: 'Moisturizer', category: 'جلدية', price: '85', usage: 'ترطيب البشرة الجافة.', dosage: 'دهنة صباحاً ومساءً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'واقي شمس SPF 50', nameEn: 'Sunscreen SPF 50', category: 'جلدية', price: '120', usage: 'حماية من الشمس.', dosage: 'قبل الخروج بـ 15 دقيقة.', imageUrl: 'https://images.pexels.com/photos/5069607/pexels-photo-5069607.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'موبيروسين مرهم', nameEn: 'Mupirocin', category: 'جلدية', price: '65', usage: 'التهابات الجلد البكتيرية.', dosage: 'دهنة 3 مرات يومياً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'ميكونازول كريم', nameEn: 'Miconazole', category: 'جلدية', price: '45', usage: 'الفطريات الجلدية.', dosage: 'دهنة مرتين يومياً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كلوتريمازول كريم', nameEn: 'Clotrimazole', category: 'جلدية', price: '40', usage: 'الفطريات الجلدية.', dosage: 'دهنة مرتين يومياً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'هيدروكورتيزون كريم', nameEn: 'Hydrocortisone', category: 'جلدية', price: '40', usage: 'الإكزيما والحساسية.', dosage: 'دهنة مرتين يومياً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'بيتاديرم كريم', nameEn: 'Betaderm', category: 'جلدية', price: '55', usage: 'الالتهابات الجلدية.', dosage: 'دهنة مرتين يومياً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كريم فيوسيدين', nameEn: 'Fucidin', category: 'جلدية', price: '50', usage: 'التهابات الجلد البكتيرية.', dosage: 'دهنة مرتين يومياً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كالامين لوشن', nameEn: 'Calamine', category: 'جلدية', price: '35', usage: 'الحكة والطفح الجلدي.', dosage: 'دهنة 3-4 مرات يومياً.', imageUrl: 'https://images.pexels.com/photos/4202325/pexels-photo-4202325.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'شامبو قطران الفحم', nameEn: 'Coal Tar Shampoo', category: 'جلدية', price: '95', usage: 'الصدفية والقشرة.', dosage: 'مرتين أسبوعياً.', imageUrl: 'https://images.pexels.com/photos/4202325/pexels-photo-4202325.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كريم أكسيد الزنك', nameEn: 'Zinc Oxide', category: 'جلدية', price: '30', usage: 'التسلخات والحفاض.', dosage: 'دهنة 2-3 مرات يومياً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'مرهم وايتبيلد', nameEn: 'Whitfield', category: 'جلدية', price: '40', usage: 'الفطريات الجلدية.', dosage: 'دهنة مرتين يومياً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),

  // ===== مطهرات =====
  Medicine(nameAr: 'كلورهيكسيدين محلول', nameEn: 'Chlorhexidine', category: 'مطهرات', price: '40', usage: 'تطهير الجروح.', dosage: 'دهنة موضعية.', imageUrl: 'https://images.pexels.com/photos/4202325/pexels-photo-4202325.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'بيتادين محلول', nameEn: 'Betadine', category: 'مطهرات', price: '45', usage: 'تطهير الجروح.', dosage: 'دهنة موضعية.', imageUrl: 'https://images.pexels.com/photos/4202325/pexels-photo-4202325.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كحول إيثيلي 70%', nameEn: 'Ethyl Alcohol 70%', category: 'مطهرات', price: '30', usage: 'تطهير الأسطح والجلد.', dosage: 'يُمسح ويترك ليجف.', imageUrl: 'https://images.pexels.com/photos/4202325/pexels-photo-4202325.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كلوروكسيلينول', nameEn: 'Chloroxylenol', category: 'مطهرات', price: '35', usage: 'مطهر للجروح والأسطح.', dosage: 'يُخفف حسب التعليمات.', imageUrl: 'https://images.pexels.com/photos/4202325/pexels-photo-4202325.jpeg?auto=compress&cs=tinysrgb&w=400'),

  // ===== أدوية نسائية =====
  Medicine(nameAr: 'حبوب منع الحمل', nameEn: 'Contraceptive Pills', category: 'أدوية نسائية', price: '45', usage: 'منع الحمل.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3652090/pexels-photo-3652090.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'ميزوبروستول', nameEn: 'Misoprostol', category: 'أدوية نسائية', price: '95', usage: 'تحفيز الولادة.', dosage: 'حسب تعليمات الطبيب.', imageUrl: 'https://images.pexels.com/photos/3652090/pexels-photo-3652090.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كلوميفين', nameEn: 'Clomiphene', category: 'أدوية نسائية', price: '150', usage: 'منشط للمبايض.', dosage: 'حسب تعليمات الطبيب.', imageUrl: 'https://images.pexels.com/photos/3652090/pexels-photo-3652090.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'بروجسترون تحاميل', nameEn: 'Progesterone', category: 'أدوية نسائية', price: '160', usage: 'تثبيت الحمل.', dosage: 'حسب تعليمات الطبيب.', imageUrl: 'https://images.pexels.com/photos/3652090/pexels-photo-3652090.jpeg?auto=compress&cs=tinysrgb&w=400'),

  // ===== أدوية رجال =====
  Medicine(nameAr: 'سيلدينافيل', nameEn: 'Sildenafil', category: 'أدوية رجال', price: '120', usage: 'ضعف الانتصاب.', dosage: 'قرص قبل الجماع بساعة.', imageUrl: 'https://images.pexels.com/photos/3652097/pexels-photo-3652097.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'تامسولوسين', nameEn: 'Tamsulosin', category: 'أدوية رجال', price: '110', usage: 'تضخم البروستاتا.', dosage: 'كبسولة يومياً.', imageUrl: 'https://images.pexels.com/photos/3873186/pexels-photo-3873186.jpeg?auto=compress&cs=tinysrgb&w=400'),

  // ===== لقاحات =====
  Medicine(nameAr: 'لقاح السل BCG', nameEn: 'BCG Vaccine', category: 'لقاحات', price: '0', usage: 'الوقاية من السل.', dosage: 'حقنة تحت الجلد.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'لقاح التهاب الكبد ب', nameEn: 'Hepatitis B Vaccine', category: 'لقاحات', price: '0', usage: 'الوقاية من التهاب الكبد ب.', dosage: '3 جرعات.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'لقاح الكزاز', nameEn: 'Tetanus Vaccine', category: 'لقاحات', price: '0', usage: 'الوقاية من الكزاز.', dosage: '0.5 مل حقن عضلي.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'لقاح شلل الأطفال', nameEn: 'Polio Vaccine', category: 'لقاحات', price: '0', usage: 'الوقاية من شلل الأطفال.', dosage: 'نقط بالفم.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'لقاح الحصبة', nameEn: 'Measles Vaccine', category: 'لقاحات', price: '0', usage: 'الوقاية من الحصبة.', dosage: 'حقنة تحت الجلد.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),

  // ===== محاليل =====
  Medicine(nameAr: 'محلول جلوكوز 5%', nameEn: 'Glucose 5%', category: 'محاليل', price: '35', usage: 'محلول وريدي.', dosage: 'حسب تعليمات الطبيب.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'محلول جلوكوز 10%', nameEn: 'Glucose 10%', category: 'محاليل', price: '45', usage: 'علاج نقص السكر.', dosage: 'حقن وريدي بطيء.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'محلول ملح 0.9%', nameEn: 'Sodium Chloride 0.9%', category: 'محاليل', price: '25', usage: 'تعويض السوائل.', dosage: 'حسب تعليمات الطبيب.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'رينجر لاكتات', nameEn: 'Ringer Lactate', category: 'محاليل', price: '45', usage: 'تعويض السوائل والجفاف.', dosage: 'حسب تعليمات الطبيب.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),

  // ===== مستلزمات طبية =====
  Medicine(nameAr: 'شاش طبي', nameEn: 'Medical Gauze', category: 'مستلزمات طبية', price: '15', usage: 'تضميد الجروح.', dosage: 'حسب الاستخدام.', imageUrl: 'https://images.pexels.com/photos/4202325/pexels-photo-4202325.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'قطن طبي', nameEn: 'Cotton Roll', category: 'مستلزمات طبية', price: '20', usage: 'تنظيف الجروح.', dosage: 'حسب الاستخدام.', imageUrl: 'https://images.pexels.com/photos/4202325/pexels-photo-4202325.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كمامة طبية', nameEn: 'Face Mask', category: 'مستلزمات طبية', price: '30', usage: 'الوقاية من العدوى.', dosage: 'تُستخدم مرة واحدة.', imageUrl: 'https://images.pexels.com/photos/4202325/pexels-photo-4202325.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'سرنجة 5 مل', nameEn: 'Syringe 5ml', category: 'مستلزمات طبية', price: '5', usage: 'للحقن.', dosage: 'تُستخدم مرة واحدة.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'جهاز قياس الضغط', nameEn: 'BP Monitor', category: 'مستلزمات طبية', price: '600', usage: 'قياس ضغط الدم.', dosage: 'حسب الاستخدام.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'جهاز قياس السكر', nameEn: 'Glucometer', category: 'مستلزمات طبية', price: '450', usage: 'قياس سكر الدم.', dosage: 'حسب الاستخدام.', imageUrl: 'https://images.pexels.com/photos/3735747/pexels-photo-3735747.jpeg?auto=compress&cs=tinysrgb&w=400'),
];
