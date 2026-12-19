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
  Medicine(nameAr: 'باراسيتامول', nameEn: 'Paracetamol', category: 'مسكنات', price: '25', usage: 'مسكن وخافض حرارة للصداع.', dosage: 'قرص كل 6 ساعات.', imageUrl: 'https://images.pexels.com/photos/3652097/pexels-photo-3652097.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'إيبوبروفين', nameEn: 'Ibuprofen', category: 'مسكنات', price: '35', usage: 'آلام المفاصل والعضلات.', dosage: 'قرص كل 8 ساعات بعد الأكل.', imageUrl: 'https://images.pexels.com/photos/3873178/pexels-photo-3873178.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'أموكسيسيلين', nameEn: 'Amoxicillin', category: 'مضادات حيوية', price: '45', usage: 'التهابات الحلق والأذن والصدر.', dosage: 'قرص كل 8 ساعات.', imageUrl: 'https://images.pexels.com/photos/208512/pexels-photo-208512.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'أوميبرازول', nameEn: 'Omeprazole', category: 'المعدة', price: '55', usage: 'الحموضة والقرحة.', dosage: 'كبسولة قبل الفطار.', imageUrl: 'https://images.pexels.com/photos/3873186/pexels-photo-3873186.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'فيتامين سي', nameEn: 'Vitamin C', category: 'فيتامينات', price: '60', usage: 'تقوية المناعة.', dosage: 'قرص يومياً.', imageUrl: 'https://images.pexels.com/photos/3735149/pexels-photo-3735149.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كونكور', nameEn: 'Concor', category: 'الضغط', price: '45', usage: 'ارتفاع ضغط الدم.', dosage: 'قرص يومياً صباحاً.', imageUrl: 'https://images.pexels.com/photos/3873186/pexels-photo-3873186.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'جلوكوفاج', nameEn: 'Glucophage', category: 'السكر', price: '65', usage: 'تنظيم السكر.', dosage: 'قرص مرتين يومياً مع الأكل.', imageUrl: 'https://images.pexels.com/photos/3683071/pexels-photo-3683071.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'فولتارين جيل', nameEn: 'Voltaren', category: 'العظام', price: '65', usage: 'آلام المفاصل.', dosage: 'دهنة موضعية.', imageUrl: 'https://images.pexels.com/photos/3683074/pexels-photo-3683074.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'كريم مرطب', nameEn: 'Moisturizer', category: 'العناية والجمال', price: '85', usage: 'ترطيب البشرة.', dosage: 'دهنة صباحاً ومساءً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'واقي شمس', nameEn: 'Sunscreen', category: 'العناية والجمال', price: '120', usage: 'حماية من الشمس.', dosage: 'قبل الخروج بـ 15 دقيقة.', imageUrl: 'https://images.pexels.com/photos/5069607/pexels-photo-5069607.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'موبيروسين', nameEn: 'Mupirocin', category: 'جلدية', price: '65', usage: 'التهابات الجلد البكتيرية.', dosage: 'دهنة 3 مرات يومياً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
  Medicine(nameAr: 'ميكونازول', nameEn: 'Miconazole', category: 'جلدية', price: '45', usage: 'الفطريات الجلدية.', dosage: 'دهنة مرتين يومياً.', imageUrl: 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=400'),
];
