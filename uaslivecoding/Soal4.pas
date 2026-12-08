program Soal4;
uses crt;

type
  TNasabah = record
    NoRek: string[10];
    Nama: string[25];
    SaldoAwal, Setoran, SaldoAkhir: longint;
  end;

var
  nsbh: array[1..30] of TNasabah;
  NoRek, Nama: string;
  saldoawal, setoran, saldoakhir: longint;

begin
  clrscr;
  repeat write('Jumlah paket dikirim (1-40): '); readln(n); until (n >= 1) and (n <= 40);

  for i := 1 to n do
  begin
    writeln('Nasabah ke-', i);
    with pkt[i] do
    begin
      write('Nama: '); readln(Nama);
      write('NoRek: '); readln(Norek);
      repeat
        write('  Layanan (R=Reguler, K=Kilat): ');
        readln(Layanan); Layanan := upcase(Layanan);
      until (Layanan = 'R') or (Layanan = 'K');
      repeat
        write('  Asuransi? (Y/N): ');
        readln(Asuransi); Asuransi := upcase(Asuransi);
      until (Asuransi = 'Y') or (Asuransi = 'N');

      dasar := (Berat * 5000) + (Jarak * 200);
      if Layanan = 'K' then dasar := dasar * 1.5;
      if Asuransi = 'Y' then Ongkir := dasar + 15000
      else Ongkir := dasar;
    end;
  end;

  totOngkir := 0;
  jmlKilat := 0;
  jmlReg := 0;
  idxBerat := 1;

  writeln;
  writeln('REKAP NASABAH');
  for i := 1 to n do
  begin
    writeln(nsbh[i].Resi:10, ' | ', pkt[i].Tujuan:18, ' | ', pkt[i].Berat:5:1, ' kg | ', pkt[i].Layanan, ' | Rp', pkt[i].Ongkir:0:0);
    totOngkir := totOngkir + pkt[i].Ongkir;
    if pkt[i].Layanan = 'K' then jmlKilat := jmlKilat + 1 else jmlReg := jmlReg + 1;
    if pkt[i].Berat > pkt[idxBerat].Berat then idxBerat := i;
  end;
  writeln('Total Pendapatan Ongkir : Rp', totOngkir:0:0);
  writeln('Paket Terberat          : ', pkt[idxBerat].Resi, ' (', pkt[idxBerat].Berat:0:1, ' kg)');
  writeln('Kilat: ', jmlKilat, ' paket | Reguler: ', jmlReg, ' paket');
  readln;
end.