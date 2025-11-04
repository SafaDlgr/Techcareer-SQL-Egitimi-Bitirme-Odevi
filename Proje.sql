CREATE TABLE Musteri (
    id INT PRIMARY KEY IDENTITY(1,1), 
    ad NVARCHAR(50) NOT NULL,
    soyad NVARCHAR(50) NOT NULL,
    email NVARCHAR(100) UNIQUE NOT NULL,
    sehir NVARCHAR(50),
    kayit_tarihi DATE DEFAULT GETDATE()
);

CREATE TABLE Kategori(
    id INT PRIMARY KEY IDENTITY(1,1),
    ad NVARCHAR(50) NOT NULL
);

CREATE TABLE Satici(
    id INT PRIMARY KEY IDENTITY(1,1),
    ad NVARCHAR(50) NOT NULL,
    adres NVARCHAR(100) NOT NULL,
    telefon NVARCHAR(20) NOT NULL
);


CREATE TABLE Urun(
    id INT PRIMARY KEY IDENTITY(1,1),
    ad NVARCHAR(50) NOT NULL,
    fiyat DECIMAL(10,2) NOT NULL CHECK (fiyat >= 0),
    stok INT NOT NULL CHECK (stok >= 0),
    kategori_id INT NOT NULL,
    satici_id INT NOT NULL,
    FOREIGN KEY (kategori_id) REFERENCES Kategori(id),
    FOREIGN KEY (satici_id) REFERENCES Satici(id)
);

CREATE TABLE Siparis(
    id INT PRIMARY KEY IDENTITY(1,1),
    tarih DATETIME DEFAULT GETDATE(),
    toplam_tutar DECIMAL(10,2) NOT NULL,
    odeme_turu NVARCHAR(20) NOT NULL,
    musteri_id INT NOT NULL,
    FOREIGN KEY (musteri_id) REFERENCES Musteri(id)
);

CREATE TABLE Siparis_Detay(
    id INT PRIMARY KEY IDENTITY(1,1),
    siparis_id INT NOT NULL,
    urun_id INT NOT NULL,
    adet INT NOT NULL CHECK (adet >= 0),
    fiyat DECIMAL(10,2) NOT NULL CHECK (fiyat >= 0),
    FOREIGN KEY (siparis_id) REFERENCES Siparis(id),
    FOREIGN KEY (urun_id) REFERENCES Urun(id)
);

INSERT INTO Musteri (ad, soyad, email, sehir) 
VALUES
('Ali', 'Yılmaz', 'ali.yilmaz@example.com', 'İstanbul'),
('Ayşe', 'Demir', 'ayse.demir@example.com', 'Ankara'),
('Mehmet', 'Kaya', 'mehmet.kaya@example.com', 'İzmir'),
('Zeynep', 'Çelik', 'zeynep.celik@example.com', 'Bursa'),
('Ahmet', 'Şahin', 'ahmet.sahin@example.com', 'Antalya'),
('Elif', 'Aydın', 'elif.aydin@example.com', 'Adana'),
('Mustafa', 'Koç', 'mustafa.koc@example.com', 'Gaziantep'),
('Fatma', 'Öztürk', 'fatma.ozturk@example.com', 'Konya'),
('Emre', 'Yıldız', 'emre.yildiz@example.com', 'Kayseri'),
('Hüseyin', 'Kurt', 'huseyin.kurt@example.com', 'Mersin'),
('Hakan', 'Eren', 'hakan.eren@example.com', 'Samsun'),
('Merve', 'Polat', 'merve.polat@example.com', 'Trabzon'),
('Burak', 'Sezer', 'burak.sezer@example.com', 'Eskişehir'),
('Gamze', 'Kara', 'gamze.kara@example.com', 'Diyarbakır'),
('Okan', 'Çetin', 'okan.cetin@example.com', 'Malatya'),
('Selin', 'Güneş', 'selin.gunes@example.com', 'Balıkesir'),
('Kaan', 'Aslan', 'kaan.aslan@example.com', 'Manisa'),
('Pelin', 'Aksoy', 'pelin.aksoy@example.com', 'Sakarya'),
('Serkan', 'Bozkurt', 'serkan.bozkurt@example.com', 'Denizli'),
('Gizem', 'Yalçın', 'gizem.yalcin@example.com', 'Hatay'),
('Yusuf', 'Çakır', 'yusuf.cakir@example.com', 'Kocaeli'),
('Ece', 'Erdoğan', 'ece.erdogan@example.com', 'Tekirdağ'),
('Furkan', 'Taş', 'furkan.tas@example.com', 'Ordu'),
('Buse', 'Arslan', 'buse.arslan@example.com', 'Aydın'),
('Can', 'Doğan', 'can.dogan@example.com', 'Şanlıurfa'),
('Seda', 'Akın', 'seda.akin@example.com', 'Muğla'),
('Mert', 'Ergin', 'mert.ergin@example.com', 'Van'),
('Deniz', 'Toprak', 'deniz.toprak@example.com', 'Kahramanmaraş'),
('Cem', 'Türkmen', 'cem.turkmen@example.com', 'Çorum'),
('Sevil', 'Işık', 'sevil.isik@example.com', 'Elazığ'),
('Tolga', 'Köse', 'tolga.kose@example.com', 'Erzurum'),
('Sinem', 'Özkan', 'sinem.ozkan@example.com', 'Sivas'),
('Onur', 'Kılıç', 'onur.kilic@example.com', 'Afyon'),
('Ebru', 'Demirtaş', 'ebru.demirtas@example.com', 'Kütahya'),
('İsmail', 'Güler', 'ismail.guler@example.com', 'Niğde'),
('Cansu', 'Karakaya', 'cansu.karakaya@example.com', 'Yozgat'),
('Halil', 'Uçar', 'halil.ucar@example.com', 'Rize'),
('Nur', 'Bayram', 'nur.bayram@example.com', 'Batman'),
('Ömer', 'Sağlam', 'omer.saglam@example.com', 'Kırıkkale'),
('Ezgi', 'Altun', 'ezgi.altun@example.com', 'Çanakkale'),
('Tuna', 'Acar', 'tuna.acar@example.com', 'Isparta'),
('Nisa', 'Ergin', 'nisa.ergin@example.com', 'Bolu'),
('Volkan', 'Arı', 'volkan.ari@example.com', 'Uşak'),
('Derya', 'Kurtuluş', 'derya.kurtulus@example.com', 'Siirt'),
('Selma', 'Öztürk', 'selma.ozturk@example.com', 'Karabük'),
('Barış', 'Şimşek', 'baris.simsek@example.com', 'Tokat'),
('Arda', 'Ateş', 'arda.ates@example.com', 'Kırşehir'),
('Hande', 'Boz', 'hande.boz@example.com', 'Amasya'),
('Kerem', 'Özdemir', 'kerem.ozdemir@example.com', 'Bilecik'),
('Nil', 'Başar', 'nil.basar@example.com', 'Giresun');


INSERT INTO Kategori (ad)
VALUES
('Elektronik'),
('Moda'),
('Ev & Yaşam'),
('Spor & Outdoor'),
('Kitap & Kırtasiye'),
('Oyuncak'),
('Kozmetik'),
('Anne & Bebek'),
('Mücevher & Aksesuar'),
('Market'),
('Otomotiv'),
('Evcil Hayvan Ürünleri');

INSERT INTO Satici (ad, adres, telefon) 
VALUES
('TeknoPlus', 'İstanbul, Şişli', '0212-678-9012'),
('Moda Trend', 'Ankara, Kızılay', '0312-789-0123'),
('Ev Konfor', 'İzmir, Karşıyaka', '0232-890-1234'),
('Outdoor Zone', 'Bursa, Osmangazi', '0224-901-2345'),
('Kitap Köşesi', 'İstanbul, Ataşehir', '0216-012-3456'),
('Oyun Dünyası', 'Ankara, Çankaya', '0312-123-4567'),
('Beauty Center', 'İzmir, Konak', '0232-234-5678'),
('Bebek Şehri', 'Antalya, Kepez', '0242-345-6789'),
('Takı Evi', 'İstanbul, Beşiktaş', '0212-456-7890'),
('Market Maxi', 'İzmir, Bornova', '0232-567-8901'),
('OtoMarket Plus', 'Ankara, Yenimahalle', '0312-678-9012'),
('PetShop Center', 'Bursa, Nilüfer', '0224-789-0123'),
('Elektronik Plus', 'İstanbul, Bakırköy', '0212-890-1234'),
('Spor Market', 'Adana, Çukurova', '0322-901-2345'),
('Kırtasiye Plus', 'İstanbul, Kadıköy', '0216-123-4567'),
('Tekno Market', 'İstanbul, Kadıköy', '0216-123-4567'),
('Moda Dünyası', 'İstanbul, Beşiktaş', '0212-234-5678'),
('Ev Yaşam', 'Ankara, Çankaya', '0312-345-6789'),
('Outdoor Spor', 'İzmir, Karşıyaka', '0232-456-7890'),
('Kitap Evi', 'İstanbul, Bakırköy', '0212-567-8901'),
('Oyuncak Dünyası', 'Ankara, Yenimahalle', '0312-678-9012'),
('Güzellik Merkezi', 'İzmir, Konak', '0232-789-0123'),
('Bebek Dünyası', 'Bursa, Nilüfer', '0224-890-1234'),
('Takı Tasarım', 'İstanbul, Kadıköy', '0216-901-2345'),
('Market Plus', 'Antalya, Muratpaşa', '0242-012-3456'),
('OtoMarket', 'İstanbul, Beylikdüzü', '0212-123-4567'),
('Evcil Dostlar', 'Ankara, Etimesgut', '0312-234-5678'),
('Elektronik Dünyası', 'İzmir, Bornova', '0232-345-6789'),
('Spor Malzemeleri', 'Adana, Seyhan', '0322-456-7890'),
('Kırtasiye Dünyası', 'İstanbul, Üsküdar', '0216-567-8901');

INSERT INTO Urun (ad, fiyat, stok, kategori_id, satici_id) 
VALUES
('Laptop Model A', 4500, 20, 1, 1),
('Telefon Model X', 3200, 30, 1, 1),
('Tablet Model Z', 2100, 25, 1, 1),
('Kulaklık Wireless', 800, 40, 1, 1),
('Erkek T-shirt', 250, 50, 2, 2),
('Kadın Elbise', 450, 30, 2, 2),
('Erkek Kot Pantolon', 350, 40, 2, 2),
('Ayakkabı Spor', 500, 25, 2, 2),
('Kanepe 3 Kişilik', 3500, 10, 3, 3),
('Yemek Masası', 2500, 8, 3, 3),
('Sandalye Ahşap', 450, 20, 3, 3),
('Kitaplık Modern', 800, 15, 3, 3),
('Koşu Ayakkabısı', 400, 30, 4, 4),
('Bisiklet Dağ', 2500, 10, 4, 4),
('Yoga Mat', 350, 50, 4, 4),
('Spor Çantası', 200, 25, 4, 4),
('Roman: Kayıp Zaman', 120, 50, 5, 5),
('Ders Kitabı Matematik', 200, 40, 5, 5),
('Defter 100 Sayfa', 50, 100, 5, 5),
('Kalem Seti', 75, 150, 5, 5),
('Lego Seti 500 Parça', 350, 40, 6, 6),
('Peluş Ayı 50cm', 250, 60, 6, 6),
('Araba Oyuncak', 180, 100, 6, 6),
('Puzzle 1000 Parça', 300, 50, 6, 6),
('Parfüm Kadın', 500, 25, 7, 7),
('Ruj Seti', 250, 50, 7, 7),
('Nemlendirici Krem', 200, 40, 7, 7),
('Şampuan 500ml', 150, 60, 7, 7),
('Bebek Bezi 50li', 200, 80, 8, 8),
('Mama Sandalyesi', 450, 20, 8, 8),
('Bebek Arabası', 2500, 10, 8, 8),
('Biberon Seti', 150, 50, 8, 8),
('Altın Kolye', 2000, 10, 9, 9),
('Gümüş Bilezik', 900, 20, 9, 9),
('Saat Erkek', 1500, 15, 9, 9),
('Yüzük Kadın', 1200, 25, 9, 9),
('Çikolata 100g', 25, 200, 10, 10),
('Kahve 500g', 120, 50, 10, 10),
('Süt 1L', 30, 100, 10, 10),
('Paket Makarna 500g', 35, 80, 10, 10),
('Araç Lastiği', 1500, 15, 11, 11),
('Motor Yağı 1L', 200, 50, 11, 11),
('Akü 12V', 1200, 20, 11, 11),
('Araba Camı', 900, 10, 11, 11),
('Kedi Maması 1kg', 120, 50, 12, 12),
('Köpek Tasması', 200, 30, 12, 12),
('Kuş Kafesi', 450, 15, 12, 12),
('Akvaryum 30L', 800, 10, 12, 12),
('TV 55 İnç', 4500, 20, 1, 13),
('Bluetooth Hoparlör', 350, 50, 1, 13),
('Dijital Kamera', 2500, 15, 1, 13),
('Powerbank 20000mAh', 400, 30, 1, 13),
('Koşu Bandı', 3500, 5, 4, 14),
('Dumbell Seti', 800, 10, 4, 14),
('Fitness Eldiveni', 150, 25, 4, 14),
('Yoga Topu', 250, 20, 4, 14),
('Pilot Kalem Seti', 100, 150, 5, 15),
('Defter 200 Sayfa', 75, 80, 5, 15),
('Planlayıcı 2025', 200, 40, 5, 15),
('Marker Seti', 120, 60, 5, 15),
('Oyun Konsolu', 5500, 20, 1, 16),
('Monitör 27 İnç', 2500, 15, 1, 16),
('SSD 1TB', 1500, 25, 1, 16),
('Klavyeli Mouse Seti', 400, 30, 1, 16),
('Kadın Çanta', 500, 35, 2, 17),
('Erkek Mont', 700, 20, 2, 17),
('Kadın Bot', 800, 25, 2, 17),
('Şapka Unisex', 150, 40, 2, 17),
('Buzdolabı', 5500, 8, 3, 18),
('Çamaşır Makinesi', 4500, 5, 3, 18),
('Mikrodalga Fırın', 1200, 10, 3, 18),
('Su Isıtıcı', 250, 30, 3, 18),
('Dağ Bisikleti', 3000, 10, 4, 19),
('Trekking Ayakkabısı', 600, 25, 4, 19),
('Sırt Çantası', 450, 30, 4, 19),
('Çadır 4 Kişilik', 1500, 10, 4, 19),
('Roman: Gizli Bahçe', 150, 50, 5, 20),
('Çocuk Hikayeleri', 120, 60, 5, 20),
('Ansiklopedi Seti', 500, 20, 5, 20),
('Resimli Defter', 80, 100, 5, 20),
('Barbie Bebek', 250, 60, 6, 21),
('Lego City Seti', 400, 40, 6, 21),
('Araba Modeli', 180, 80, 6, 21),
('Puzzle 500 Parça', 150, 50, 6, 21),
('Fondöten', 300, 40, 7, 22),
('Göz Kalemi', 120, 50, 7, 22),
('Parfüm Erkek', 500, 30, 7, 22),
('Oje Seti', 100, 60, 7, 22),
('Bebek Arabası', 3000, 10, 8, 23),
('Bebek Bezi 60lı', 250, 70, 8, 23),
('Mama Sandalyesi Deluxe', 600, 20, 8, 23),
('Biberon Seti Premium', 250, 40, 8, 23),
('Gümüş Kolye', 700, 15, 9, 24),
('Altın Küpe', 1500, 10, 9, 24),
('Saat Kadın', 1200, 20, 9, 24),
('Bilezik Seti', 900, 25, 9, 24),
('Çay 1kg', 120, 60, 10, 25),
('Şeker 500g', 80, 100, 10, 25),
('Un 1kg', 40, 80, 10, 25),
('Sıvı Yağ 1L', 100, 50, 10, 25),
('Araç Ampul Seti', 150, 30, 11, 26),
('Fren Balatası', 450, 20, 11, 26),
('Araç Temizleme Seti', 250, 50, 11, 26),
('Jant 16 İnç', 1200, 10, 11, 26),
('Kedi Tırmalama Tahtası', 300, 20, 12, 27),
('Köpek Maması 2kg', 250, 50, 12, 27),
('Kuş Yem Seti', 150, 80, 12, 27),
('Akvaryum 50L', 1200, 10, 12, 27),
('Akıllı Saat', 1200, 30, 1, 28),
('Projeksiyon Cihazı', 2500, 15, 1, 28),
('Fotoğraf Makinesi', 3000, 10, 1, 28),
('Powerbank 10000mAh', 350, 50, 1, 28),
('Dambıl 5kg', 200, 50, 4, 29),
('Koşu Bandı Katlanır', 3000, 8, 4, 29),
('Spor Ayakkabı', 400, 30, 4, 29),
('Yoga Mat Premium', 500, 20, 4, 29),
('Resimli Defter Seti', 120, 100, 5, 30),
('Çocuk Boyama Kitabı', 80, 60, 5, 30),
('Kalem Kutusu', 150, 50, 5, 30),
('Planlayıcı 2025 Deluxe', 250, 30, 5, 30);


INSERT INTO Siparis (tarih, toplam_tutar, odeme_turu, musteri_id)
VALUES
('2025-06-16', 4451, 'Kredi Kartı', 29),
('2025-07-21', 570, 'Kapıda Ödeme', 4),
('2025-08-21', 4589, 'Kredi Kartı', 8),
('2025-06-10', 1000, 'Kapıda Ödeme', 16),
('2025-06-30', 2569, 'Havale/EFT', 41),
('2025-07-18', 4197, 'Kredi Kartı', 46),
('2025-07-16', 4385, 'Kapıda Ödeme', 22),
('2025-06-06', 3554, 'Kredi Kartı', 11),
('2025-07-31', 1377, 'Havale/EFT', 29),
('2025-08-16', 1950, 'Kredi Kartı', 28),
('2025-07-03', 2999, 'Kredi Kartı', 2),
('2025-08-21', 3232, 'Kredi Kartı', 46),
('2025-06-28', 4609, 'Kredi Kartı', 18),
('2025-08-03', 3617, 'Kapıda Ödeme', 42),
('2025-08-19', 2449, 'Kapıda Ödeme', 26),
('2025-08-17', 2396, 'Kapıda Ödeme', 15),
('2025-07-27', 2971, 'Kredi Kartı', 21),
('2025-08-28', 3193, 'Havale/EFT', 39),
('2025-06-24', 1154, 'Kapıda Ödeme', 27),
('2025-06-28', 614, 'Kapıda Ödeme', 4),
('2025-07-16', 1423, 'Kredi Kartı', 9),
('2025-07-09', 4111, 'Kapıda Ödeme', 32),
('2025-06-28', 4497, 'Kredi Kartı', 2),
('2025-08-07', 2515, 'Havale/EFT', 40),
('2025-08-04', 4543, 'Kapıda Ödeme', 32),
('2025-07-11', 1783, 'Kapıda Ödeme', 32),
('2025-08-20', 4502, 'Kredi Kartı', 46),
('2025-07-28', 4445, 'Kredi Kartı', 43),
('2025-07-12', 1010, 'Kapıda Ödeme', 50),
('2025-06-05', 973, 'Kredi Kartı', 13),
('2025-06-04', 3064, 'Kredi Kartı', 10),
('2025-07-16', 3257, 'Havale/EFT', 32),
('2025-06-15', 1073, 'Havale/EFT', 2),
('2025-08-29', 3916, 'Kapıda Ödeme', 34),
('2025-07-15', 2404, 'Havale/EFT', 30),
('2025-08-12', 3076, 'Kredi Kartı', 46),
('2025-08-28', 1162, 'Kredi Kartı', 16),
('2025-08-31', 4560, 'Kapıda Ödeme', 49),
('2025-07-21', 3113, 'Kapıda Ödeme', 14),
('2025-07-22', 1672, 'Kapıda Ödeme', 21),
('2025-07-19', 4284, 'Kredi Kartı', 39),
('2025-07-22', 2270, 'Havale/EFT', 18),
('2025-06-09', 4740, 'Havale/EFT', 43),
('2025-06-03', 1947, 'Kapıda Ödeme', 23),
('2025-08-15', 3159, 'Kapıda Ödeme', 35),
('2025-06-04', 1133, 'Kredi Kartı', 30),
('2025-06-05', 1518, 'Havale/EFT', 5),
('2025-08-15', 879, 'Kapıda Ödeme', 12),
('2025-06-06', 2187, 'Havale/EFT', 45),
('2025-07-29', 614, 'Kapıda Ödeme', 35),
('2025-08-27', 3899, 'Kredi Kartı', 16),
('2025-08-16', 2922, 'Havale/EFT', 24),
('2025-06-21', 2456, 'Havale/EFT', 43),
('2025-07-29', 4389, 'Kapıda Ödeme', 41),
('2025-08-25', 1040, 'Havale/EFT', 17),
('2025-08-08', 1135, 'Kapıda Ödeme', 15),
('2025-06-18', 3650, 'Kapıda Ödeme', 32),
('2025-07-28', 1031, 'Havale/EFT', 13),
('2025-07-13', 4463, 'Kredi Kartı', 37),
('2025-07-31', 2742, 'Kredi Kartı', 40),
('2025-08-01', 2834, 'Havale/EFT', 48),
('2025-07-18', 1462, 'Kredi Kartı', 23),
('2025-06-17', 2123, 'Havale/EFT', 44),
('2025-07-28', 574, 'Kapıda Ödeme', 39),
('2025-07-09', 4130, 'Kredi Kartı', 4),
('2025-08-21', 2325, 'Havale/EFT', 32),
('2025-06-11', 4894, 'Kapıda Ödeme', 28),
('2025-07-25', 4287, 'Kredi Kartı', 28),
('2025-07-06', 2217, 'Havale/EFT', 48),
('2025-08-14', 3850, 'Kredi Kartı', 5),
('2025-06-15', 4009, 'Havale/EFT', 38),
('2025-06-05', 983, 'Kapıda Ödeme', 19),
('2025-07-10', 4067, 'Kapıda Ödeme', 39),
('2025-08-17', 933, 'Kredi Kartı', 27),
('2025-06-03', 2350, 'Kredi Kartı', 42),
('2025-08-07', 4792, 'Havale/EFT', 32),
('2025-07-23', 910, 'Kapıda Ödeme', 32),
('2025-06-01', 679, 'Kredi Kartı', 50),
('2025-06-13', 2727, 'Kapıda Ödeme', 12),
('2025-08-02', 1240, 'Kredi Kartı', 30);


INSERT INTO Siparis_Detay (siparis_id, urun_id, adet, fiyat)
VALUES
(1,120,3,250),
(1,114,1,3000),
(1,93,1,700),
(2,40,2,35),
(2,65,1,500),
(3,1,1,4500),
(3,39,3,30),
(4,116,2,500),
(5,110,1,2500),
(5,40,2,35),
(6,3,2,2100),
(7,109,1,1200),
(7,106,3,250),
(7,68,3,150),
(7,81,2,250),
(7,76,1,1500),
(8,111,1,3000),
(8,98,2,80),
(8,115,1,400),
(9,95,1,1200),
(9,83,1,180),
(10,23,10,180),
(10,32,1,150),
(11,74,5,600),
(12,78,2,120),
(12,35,1,1500),
(12,41,1,1500),
(13,31,1,2500),
(13,33,1,2000),
(13,100,1,100),
(14,86,1,120),
(14,87,1,500),
(14,89,1,3000),
(15,59,10,200),
(15,75,1,450),
(16,71,2,1200),
(17,58,1,75),
(17,26,10,250),
(17,13,1,400),
(18,2,1,3200),
(19,19,3,50),
(19,16,5,200),
(20,79,1,500),
(20,60,1,120),
(21,36,1,1200),
(21,37,4,25),
(21,45,1,120),
(22,82,10,400),
(22,88,1,100),
(23,49,1,4500),
(24,62,1,2500),
(25,21,13,350),
(26,44,2,900),
(27,70,1,4500),
(28,47,1,450),
(28,67,5,800),
(29,119,4,250),
(30,96,1,900),
(30,118,1,80),
(31,39,2,30),
(31,105,10,300),
(32,80,2,80),
(32,19,2,50),
(32,63,2,1500),
(33,20,1,75),
(33,22,4,250),
(34,38,1,120),
(34,48,1,800),
(34,73,1,3000),
(35,52,5,400),
(35,61,1,400),
(36,20,1,75),
(36,57,30,100),
(37,80,2,80),
(37,103,1,250),
(37,90,1,250),
(37,72,1,250),
(37,56,1,250),
(38,39,2,30),
(38,113,5,200),
(38,108,2,1200),
(38,34,1,900),
(38,29,1,200),
(39,94,2,1500),
(39,17,1,120),
(40,20,1,75),
(40,4,2,800),
(41,99,2,40),
(41,66,6,700),
(42,40,2,35),
(42,42,10,200),
(43,5,10,250),
(43,6,5,450),
(44,43,1,1200),
(44,11,1,450),
(44,28,2,150),
(45,9,1,3500),
(46,18,2,200),
(46,27,1,200),
(46,46,1,200),
(46,50,1,350),
(47,55,1,150),
(47,91,1,600),
(47,101,1,150),
(47,92,2,250),
(47,28,1,150),
(48,27,1,150),
(48,28,1,150),
(48,46,2,200),
(48,84,1,150),
(49,43,1,1200),
(49,104,1,1200),
(49,28,1,150),
(50,92,2,250),
(50,84,1,150),
(51,61,1,5500),
(51,112,1,350),
(52,69,1,5500),
(52,28,2,150),
(53,14,1,2500),
(54,61,1,5500),
(54,28,2,150),
(55,91,1,600.),
(55,46,2,200),
(56,92,1,250),
(56,46,2,200),
(56,101,1,150),
(56,84,2,150),
(57,53,1,3500),
(57,28,1,150),
(58,84,2,150),
(58,18,3,200),
(58,117,1,120),
(59,61,1,5500),
(59,28,2,150),
(60,14,1,2500),
(60,27,1,200),
(61,114,1,3000),
(62,91,2,600),
(62,84,1,150),
(63,14,1,2500),
(64,84,2,150),
(64,28,1,150.),
(64,6,1,200),
(65,61,1,5500),
(65,28,2,150),
(66,14,1,2500),
(67,69,1,5500),
(68,61,1,5500),
(69,14,1,2500),
(70,61,1,5500),
(71,61,1,5500),
(72,18,3,200),
(72,84,2,150),
(72,46,1,200),
(73,61,1,5500),
(74,18,3,200),
(74,84,1,150),
(74,117,1,120),
(74,46,1,200),
(75,14,1,2500),
(76,61,1,5500),
(77,84,2,1500),
(77,92,2,2500),
(77,117,1,1200),
(78,84,2,150),
(78,117,2,120),
(78,28,1,150),
(79,14,1,2500),
(79,117,1,120),
(80,91,2,600),
(80,84,1,1500),
(80,28,1,1500);


-- Yeni müşteri
INSERT INTO Musteri (ad, soyad, email, sehir)
VALUES ('Ahmet', 'Yılmaz', 'ahmet.yilmaz@example.com', 'İstanbul');

-- Yeni sipariş 
INSERT INTO Siparis (tarih, toplam_tutar, odeme_turu, musteri_id)
VALUES (GETDATE(), 1599.00, 'Kredi Kartı', 51);

-- Siparişin detayı
INSERT INTO Siparis_Detay (siparis_id, urun_id, adet, fiyat)
VALUES (81, 43, 1, 1599.00);

-- Alınan ürünün stoğu 1 azalıyor
UPDATE Urun
SET stok = stok - 1
WHERE id = 43;


-- Yanlış verilen bir sipariş siliniyor
DELETE FROM Siparis_Detay
WHERE siparis_id = 81;

DELETE FROM Siparis
WHERE id = 81;

-- Yeni dönem için siparişlerin hepsi siliniyor
TRUNCATE TABLE Siparis_Detay;
TRUNCATE TABLE Siparis;

SELECT sehir, COUNT(*) AS MusteriSayisi
FROM Musteri
GROUP BY sehir
ORDER BY MusteriSayisi DESC;


SELECT k.ad AS Kategori, SUM(sd.adet * sd.fiyat) AS ToplamSatis
FROM Kategori k
JOIN Urun u ON k.id = u.kategori_id
JOIN Siparis_Detay sd ON u.id = sd.urun_id
GROUP BY k.ad
ORDER BY ToplamSatis DESC;


SELECT MONTH(s.tarih) AS Ay, COUNT(*) AS SiparisSayisi
FROM Siparis s
GROUP BY MONTH(s.tarih)
ORDER BY Ay;


SELECT 
    s.id AS SiparisID, 
    m.ad + ' ' + m.soyad AS Musteri, 
    u.ad AS Urun, 
    sa.ad AS Satici, 
    sd.adet, 
    sd.fiyat
FROM Siparis s
JOIN Musteri m ON s.musteri_id = m.id
JOIN Siparis_Detay sd ON s.id = sd.siparis_id
JOIN Urun u ON sd.urun_id = u.id
JOIN Satici sa ON u.satici_id = sa.id;



SELECT u.id, u.ad
FROM Urun u
LEFT JOIN Siparis_Detay sd ON u.id = sd.urun_id
WHERE sd.urun_id IS NULL;


SELECT m.id, m.ad, m.soyad
FROM Musteri m
LEFT JOIN Siparis s ON m.id = s.musteri_id
WHERE s.id IS NULL;

SELECT TOP 3 k.ad AS Kategori, SUM(sd.adet * sd.fiyat) AS ToplamKazanc
FROM Siparis_Detay sd
JOIN Urun u ON sd.urun_id = u.id
JOIN Kategori k ON u.kategori_id = k.id
GROUP BY k.ad
ORDER BY ToplamKazanc DESC;

SELECT *
FROM Siparis
WHERE toplam_tutar > (SELECT AVG(toplam_tutar) FROM Siparis);

SELECT DISTINCT m.id, m.ad, m.soyad
FROM Musteri m
JOIN Siparis s ON m.id = s.musteri_id
JOIN Siparis_Detay sd ON s.id = sd.siparis_id
JOIN Urun u ON sd.urun_id = u.id
JOIN Kategori k ON u.kategori_id = k.id
WHERE k.ad LIKE '%Elektrik%' OR k.ad LIKE '%Elektronik%';



