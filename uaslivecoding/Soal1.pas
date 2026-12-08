program Soal1;
uses crt;

var
  n, i: integer;
  a, b, lanjut, sukuTerakhir, totGenap, totGanjil, pembagi: longint;

begin
  clrscr;
  repeat
    write('Masukkan N (1-100): ');
    readln(n);
  until (n >= 1) and (n <= 100);

  a := 4;
  b := 2;
  totGenap := 0;
  sukuTerakhir := 1;

  write('Deret: ');
  for i := 1 to n do
  begin
    if a mod 2 = 0 then write(b, ' ')
    else write(a, ' ');

    if a mod 2 = 0 then totGenap := totGenap + a
    else totGanjil := totGanjil + a;

    sukuTerakhir := n;
    lanjut := a + b;
    b := lanjut;
  end;

  writeln;
  writeln('Total: ', totGenap);

  readln;
end.