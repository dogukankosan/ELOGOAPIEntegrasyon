namespace EBelgeAPI.Models.DTOs;

// ── Satış Analizi (seri takipli ürünler) ──────────────────
// Tutarlar KDV HARİÇ (matrah). Kâr = Satış Matrahı − O serinin Alış Matrahı.
// İadeler (satış iade irsaliyesi) iade tarihindeki dönemden eksi olarak düşülür.
public class SatisAnaliziDto
{
    public DateTime Baslangic { get; set; }
    public DateTime Bitis { get; set; }
    public SatisOzetDto Toplam { get; set; } = new();
    public List<SatisOzetDto> AyBazli { get; set; } = new();
    public List<SatisOzetDto> AmbarBazli { get; set; } = new();
    public List<SatisOzetDto> OzelKodBazli { get; set; } = new();
    public List<SatisSatirDto> Satirlar { get; set; } = new();
}

public class SatisOzetDto
{
    public string Anahtar { get; set; } = "";
    public decimal Adet { get; set; }
    public decimal SatisTutari { get; set; }
    public decimal Maliyet { get; set; }
    public decimal Kar { get; set; }
    public decimal KarOrani { get; set; }        // Kar / SatisTutari × 100
    public int MaliyetsizAdet { get; set; }      // Alış kaydı bulunamayan satır sayısı
}

public class SatisSatirDto
{
    public DateTime? Tarih { get; set; }
    public bool Iade { get; set; }
    public string? FisNo { get; set; }
    public string? SeriNo { get; set; }
    public string? MalzemeKodu { get; set; }
    public string? MalzemeAdi { get; set; }
    public string? OzelKod { get; set; }
    public string? Ambar { get; set; }
    public string? CariKodu { get; set; }
    public string? CariUnvani { get; set; }
    public string? SatisElemani { get; set; }
    public decimal Miktar { get; set; }          // İadede eksi
    public decimal SatisTutari { get; set; }     // Matrah, iadede eksi
    public decimal KdvTutari { get; set; }
    public decimal? Maliyet { get; set; }        // null = alış kaydı bulunamadı
    public decimal Kar { get; set; }
}
