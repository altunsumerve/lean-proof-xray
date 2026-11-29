# Varsayım olarak taşınan adlandırılmış önermeler

*Kurallı üretildi (`arac/varsayım.py`). Kapsam: dökümdeki 348 teorem (baskınlık ağacının en ağır 3000 adımı arasındakiler). "Varsayan": önermeyi varsayım olarak alan teorem sayısı. "En ağır pay": bunların en ağırının ispattaki payı. "Kanıt": önermesi harfi harfine bu olan varsayımsız teorem dökümde varsa adı; yoksa, bir ispat teriminde o varsayımın yerine konan sabit (‡: bu sabit bir teorem ya da bir yapının kurucusu olabilir; kendisi başka varsayımlar taşıyabilir); o da yoksa †. † kanıtlanmadığı anlamına gelmez (ana teorem koşulsuz doğrulanmıştır); yalnızca bu kapsamda harfi harfine eşleşen teorem yoktur. Adlar koddaki adlardır; neye işaret ettikleri yorumlanmamıştır.*

Toplam 1 adlandırılmış önerme varsayım olarak taşınıyor; 0 tanesinin harfi harfine eşleşen varsayımsız kanıtı bu kapsamda var; 0 tanesi için, ispat terimi okunabilen 126 adımdan birinde o varsayımın yerine konan sabit bulundu (‡). 0 tanesinin tam adında kodun kendi koyduğu "Published" ya da "Literature" etiketi geçiyor. Aşağıda en ağır 1 tanesi var.
Tam bağımlılık grafiğinden (`arac/karsila.cpp`; konideki her bildirim tarandı, ispat bütçesi yok): 0 önermenin kurucusu, o önermeyi kendi önermesinde taşımayan bir ispatta kullanılıyor; 1 önerme, onu taşımayan bir ispatta anılıyor ya da onu taşıyan bir bildirim orada kullanılıyor; 0 önermenin kurucusunu yalnız onu taşıyan bildirimler kullanıyor; 0 önerme konide bağlanamadı. Bu sayım kenarlardan yapılır: bir bildirimin bir önermeyi varsaydığını mı sonuç olarak verdiğini mi ayırmaz.


| Önerme | Varsayan | En ağır pay | Kanıt | Tanım: katman / proje tanımı (en az) |
|---|---:|---:|---|---:|
| **SlightlyEasier** `FltRegular.CaseI.SlightlyEasier` | 1 | %2,8 | † · grafik: onu taşımayan `FltRegular.caseI` ispatında anılıyor ya da bir taşıyanı kullanılıyor (1 yerde) | 2 / 2 |
