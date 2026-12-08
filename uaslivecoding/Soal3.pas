program Soal3;
uses crt;

var
  nama: string;
  saldo, bunga, totsaldo: longint;

begin
procedure totsaldo(saldo, bunga: longint; nama: string);
var
  totsaldo: longint;
begin
  totsaldo := saldo + bunga;
  writeln;
  writeln('Nama: '); readln(nama);
  writeln('Saldo: Rp'); readln(saldo);
  writeln('Bunga: '); readln(bunga);
  writeln('Saldo Akhir: Rp '); readln(totsaldo);
  writeln('Total Saldo: Rp', totsaldo);
end;

function bunga(saldo: longint): longint;
begin
  if saldo >= 10000000 then 
    bunga := saldo * 0.05
  else 
    bunga := saldo * 0.02;
end;

begin
  clrscr;
  nama := ryaa;
  saldo := 10000000;
  totsaldo := saldo * HitungBunga;
  readln;
end.