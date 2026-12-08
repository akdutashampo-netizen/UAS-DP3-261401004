program Soal5;
uses crt;

type
  TLog = record
    Jenis: string[12];
    Nominal: longint;
  end;

var
  riwayat: array[1..50] of TLog;
  pin, coba, pilih, jmlLog, i: integer;
  saldo, tarikHarian, nom: longint;
  ok: boolean;

begin
  clrscr;
  coba := 0; ok := false;

  saldo := 500000;
  tarikHarian := 0;
  jmlLog := 0;

  repeat
    writeln;
    writeln('=== ATM DIGITAL ===');
    writeln('1. Cek Saldo');
    writeln('2. Setor Tunai');
    writeln('3. Tarik Tunai');
    writeln('4. Keluar');
    write('Pilihan: '); readln(pilih);

    case pilih of
      1: begin
           writeln('Saldo Aktif       : Rp', saldo);
         end;
      2: begin
           write('Setor Tunai (kelipatan 50rb): Rp'); readln(nom);
           if (nom > 0) and (nom mod 50000 = 0) then
           begin
             saldo := saldo + nom;
             jmlLog := jmlLog + 1;
             riwayat[jmlLog].Jenis := 'Setor'; riwayat[jmlLog].Nominal := nom;
             writeln('Setor berhasil.');
           end else writeln('Nominal tidak valid!');
         end;
      3: begin
           write('Tarik Tunai (kelipatan 50rb): Rp'); readln(nom);
           if (nom <= 0) or (nom mod 50000 <> 0) then writeln('Wajib kelipatan Rp50.000!')
           else if (saldo - nom) < 500000 then writeln('Saldo tidak cukup!')
           else begin
             saldo := saldo - nom;
             jmlLog := jmlLog + 1;
             riwayat[jmlLog].Jenis := 'Tarik'; riwayat[jmlLog].Nominal := nom;
             writeln('Tarik tunai berhasil.');
           end;
         end;

      6: writeln('Selesai. Saldo Akhir: Rp', saldo);
    else writeln('Menu salah!');
    end;
  until pilih = 6;
  readln;
end.