# RC Kapasitans ve Saglik Durumu (SoH) Kestirimi

Arduino Uno ile RC sarj egrisi ornekleme ve GNU Octave ile zaman sabiti (tau), kestirilen sigac degeri (C_est) ve saglik durumu (SoH) hesaplama calismasi.

## Olcum Mantigi
- Seri direnc: R = 1 kOhm
- Arduino ADC: 10-bit (0..1023), 5 V referans
- Zaman sabiti (tau) ve kestirilen sigac degeri (C_est) sarj egrisinden cikarilir.
- Saglik durumu: SoH = (C_est / C_nom) x 100%

## Ornek Bulgular (220 uF 50V LED Driver Kondansatorleri)
- Zayiflamis iki ozdes kondansator: tau yaklasik 187 ms, C_est yaklasik 186.5-187 uF, SoH yaklasik %85.
- Sismis / ic hasarli kondansator: Normal sarj egrisi olusmadan ADC degeri dogrudan 1023 seviyesinde sabit kalmis (ic kacak, kisa devre veya hasar isareti).

## Depo Icerigi
- Arduino olcum kodlari (.ino)
- GNU Octave analiz kodlari (.m)
- Proje notlari (Markdown klasoru)
