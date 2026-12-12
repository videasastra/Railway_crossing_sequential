# Sistem Kontrol Perlintasan Kereta Api Otomatis (5-State FSM)

Proyek Elektronika Digital — Perancangan Finite State Machine (FSM) menggunakan **3 D Flip-Flop** dengan tipe **Moore Machine**.

## Spesifikasi Sistem
* **Input:**
  * `A` (Sensor Kereta): `1` = Dekat, `0` = Jauh
  * `B` (Sensor Kepadatan): `1` = Ramai di dalam palang, `0` = Sepi/Kosong
* **Output:**
  * `Lampu_Bel`: `1` = Menyala/Berbunyi, `0` = Mati
  * `Palang`: `1` = Tertutup, `0` = Terbuka

## Daftar State (`Q2 Q1 Q0`)
* `S0 (000)` — **BUKA_TENANG**: Palang terbuka, bel mati (`00`)
* `S1 (001)` — **BEL_TUTUP**: Peringatan sebelum palang turun (`10`)
* `S2 (010)` — **PALANG_TURUN**: Proses palang menutup (`11`)
* `S3 (011)` — **KERETA_LEWAT**: Palang tertutup penuh (`01`)
* `S4 (100)` — **BUKA_DENGAN_BEL**: Palang terbuka disertai bel tanda aman (`10`)
```bash
ghdl -a railway_crossing_fsm.vhd tb_railway_crossing_fsm.vhd
ghdl -e tb_railway_crossing_fsm
ghdl -r tb_railway_crossing_fsm --vcd=gelombang.vcd --stop-time=200ns
gtkwave gelombang.vcd
