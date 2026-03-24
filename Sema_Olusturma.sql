
-- 1. Kategoriler (Temel tablo)
CREATE TABLE Kategoriler (
    KategoriID INT PRIMARY KEY IDENTITY(1,1),
    KategoriAd NVARCHAR(100) NOT NULL,
    Aciklama NVARCHAR(MAX)
);

-- 2. Ürünler (Stok ve fiyat yönetimi)
CREATE TABLE Urunler (
    UrunID INT PRIMARY KEY IDENTITY(1,1),
    UrunAd NVARCHAR(200) NOT NULL,
    KategoriID INT NOT NULL,
    BirimFiyat DECIMAL(18, 2) NOT NULL,
    StokAdedi INT DEFAULT 0,
    EklenmeTarihi DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Urun_Kategori FOREIGN KEY (KategoriID) REFERENCES Kategoriler(KategoriID)
);

-- 3. Müşteriler (Kullanıcı verileri)
CREATE TABLE Musteriler (
    MusteriID INT PRIMARY KEY IDENTITY(1,1),
    Ad NVARCHAR(50) NOT NULL,
    Soyad NVARCHAR(50) NOT NULL,
    Eposta NVARCHAR(100) UNIQUE NOT NULL,
    Sehir NVARCHAR(50),
    KayitTarihi DATETIME DEFAULT GETDATE()
);

-- 4. Siparişler (Satış ana tablosu)
CREATE TABLE Siparisler (
    SiparisID INT PRIMARY KEY IDENTITY(1,1),
    MusteriID INT NOT NULL,
    SiparisTarihi DATETIME DEFAULT GETDATE(),
    ToplamTutar DECIMAL(18, 2),
    TeslimatDurumu NVARCHAR(50) DEFAULT 'Hazırlanıyor',
    CONSTRAINT FK_Siparis_Musteri FOREIGN KEY (MusteriID) REFERENCES Musteriler(MusteriID)
);

-- 5. Sipariş Detayları (Çoktan çoğa ilişki çözümü)
CREATE TABLE SiparisDetaylari (
    DetayID INT PRIMARY KEY IDENTITY(1,1),
    SiparisID INT NOT NULL,
    UrunID INT NOT NULL,
    Adet INT NOT NULL,
    SatisFiyati DECIMAL(18, 2) NOT NULL,
    CONSTRAINT FK_Detay_Siparis FOREIGN KEY (SiparisID) REFERENCES Siparisler(SiparisID),
    CONSTRAINT FK_Detay_Urun FOREIGN KEY (UrunID) REFERENCES Urunler(UrunID)
);