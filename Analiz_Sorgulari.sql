

-- 1. EN ÇOK KAZANDIRAN İLK 5 ÜRÜN 
-- Hangi ürünlerden ne kadar toplam gelir elde edildiğini hesaplar.
SELECT TOP 5 
    U.UrunAd, 
    SUM(SD.Adet * SD.SatisFiyati) AS ToplamCiro
FROM SiparisDetaylari SD
JOIN Urunler U ON SD.UrunID = U.UrunID
GROUP BY U.UrunAd
ORDER BY ToplamCiro DESC;

-- 2. KRİTİK STOK ALARMI
-- Stok adedi 15'in altına düşen ürünleri ve kategorilerini listeler.
SELECT U.UrunAd, K.KategoriAd, U.StokAdedi
FROM Urunler U
JOIN Kategoriler K ON U.KategoriID = K.KategoriID
WHERE U.StokAdedi < 15
ORDER BY U.StokAdedi ASC;

-- 3. MÜŞTERİ HARCAMA ANALİZİ
-- En çok alışveriş yapan ilk 10 müşteriyi toplam harcamasına göre sıralar.
SELECT TOP 10 
    M.Ad, M.Soyad, 
    COUNT(S.SiparisID) AS ToplamSiparisSayisi,
    SUM(S.ToplamTutar) AS ToplamHarcananMiktar
FROM Musteriler M
JOIN Siparisler S ON M.MusteriID = S.MusteriID
GROUP BY M.MusteriID, M.Ad, M.Soyad
ORDER BY ToplamHarcananMiktar DESC;

-- 4. ŞEHİR BAZLI SATIŞ RAPORU
-- Hangi şehre ne kadarlık satış yapıldığını gösterir.
SELECT M.Sehir, SUM(S.ToplamTutar) AS SehirCirosu
FROM Musteriler M
JOIN Siparisler S ON M.MusteriID = S.MusteriID
GROUP BY M.Sehir
ORDER BY SehirCirosu DESC;

-- 5. KATEGORİ BAZLI SATIŞ PERFORMANSI
-- Kategorilerin toplam satış adetlerini karşılaştırır.
SELECT K.KategoriAd, SUM(SD.Adet) AS ToplamSatilanAdet
FROM Kategoriler K
JOIN Urunler U ON K.KategoriID = U.KategoriID
JOIN SiparisDetaylari SD ON U.UrunID = SD.UrunID
GROUP BY K.KategoriAd
ORDER BY ToplamSatilanAdet DESC;

-- 6. HİÇ SİPARİŞ VERMEMİŞ MÜŞTERİLER
-- Kayıt olup henüz alışveriş yapmayanları tespit eder (Pazarlama için).
SELECT Ad, Soyad, Eposta 
FROM Musteriler
WHERE MusteriID NOT IN (SELECT MusteriID FROM Siparisler);