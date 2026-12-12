# RC Kapasitans ve Saglik Durumu (SoH) Kestirimi

Arduino Uno ile RC sarj egrisi ornekleme ve GNU Octave ile zaman sabiti (tau), kestirilen sigac degeri (C_est) ve saglik durumu (SoH) hesaplama calismasi.

## Olcum Mantigi
- Seri direnc: R = 1 kOhm
- Arduino ADC: 10-bit (0..1023), 5 V referans
- Zaman sabiti (tau) ve kestirilen sigac degeri (C_est) sarj egrisinden cikarilir.
- Saglik durumu: SoH = (C_est / C_nom) x 100%

## Depo Icerigi
- Arduino olcum kodlari (.ino)
- GNU Octave analiz kodlari (.m)
- Proje notlari
