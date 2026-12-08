program Soal2;
uses crt;

var
  a: array[1..50] of integer;
  n, i, j, temp, max1, max2, modus, frekSekarang, frekMax: integer;
  total, median: real;
  adaMax2: boolean;

begin
  clrscr;
  repeat
    write('Masukkan jumlah Setoran N (1-50): ');
    readln(n);
  until (n >= 1) and (n <= 50);

  total := 0;
  for i := 1 to n do
  begin
    write('Setoran ke-', i, ': ');
    readln(a[i]);
    total := total + a[i];
  end;

  for i := 1 to n - 1 do
    for j := 1 to n - i do
      if a[j] > a[j + 1] then
      begin
        temp := a[j]; a[j] := a[j + 1]; a[j + 1] := temp;
      end;

  if n mod 2 <> 0 then median := a[(n div 2) + 1]
  else median := (a[n div 2] + a[(n div 2) + 1]) / 2;

  max1 := a[n];
  adaMax2 := false;
  for i := n - 1 downto 1 do
    if a[i] < max1 then
    begin
      max2 := a[i];
      adaMax2 := true;
      break;
    end;

  frekMax := 1;
  frekSekarang := 1;
  for i := 2 to n do
  begin
    if a[i] = a[i - 1] then
      frekSekarang := frekSekarang + 1
    else
      frekSekarang := 1;

    if frekSekarang > frekMax then
    begin
      frekMax := frekSekarang;
      modus := a[i];
    end;
  end;

 
  writeln;
  writeln('Total : ', total);
  writeln('Rata-rata Tabungan: ', (total / n));
  writeln('Tertinggi ke-1: ', max1);
  if adaMax2 then writeln('Tertinggi ke-2    : ', max2)
  else writeln('Tertinggi ke-2    : Tidak ada (semua angka sama)');
  readln;
end.