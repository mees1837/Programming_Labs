program Variant113;
uses Crt;

Function True_Ploshad(x: real): real;
  begin
    True_Ploshad := 1/2 * x * x * x * x - 2/3 * x * x * x - 3/2 * x * x + 12 * x;
  end;
  
Function F(x:real):real;
begin
  F := 2 * x * x * x - 2 * x * x - 3 * x + 12;
end;

Function Ploshad(x1, x2: real; n: integer;var ready3: boolean): real;
var
  h,Sy_chet,Sy_nechet,y_0,y_n: real;
  i: integer;
begin
  h := (x2 - x1) / n;
  y_0 := f(x1);
  y_n := f(x2);
  Sy_chet := 0;
  Sy_nechet := 0;

  for i:= 1 to n-1 do
  begin
    if i mod 2 <> 0 then
      Sy_nechet := Sy_nechet + f(x1+i*h)
    else
      Sy_chet := Sy_chet + F(x1+i*h)
  end;
  Ploshad := h/3 * (y_0 + 4 * Sy_nechet + 2 * Sy_chet + y_n);
  Ready3 := True;
end;

Procedure Pogreshnost(x1,x2,S: real);
var abs_p, otn_p,Exact_S: real;
begin
  exact_S := True_Ploshad(x2)-True_Ploshad(x1);
  abs_p := abs(S - Exact_S);
  Writeln('Абсолютная погрешность = ',abs_p);
  If exact_S <> 0 then
    begin
    otn_p := abs_p / abs(Exact_S);
    Writeln('Относительная погрешность = ',otn_p*100,'%');
    end
    else
    Writeln('Относительной погрешности не существует, т.к точная площадь нулевая');
end;

var
  x1, x2,S,perehod: real;
  n: integer;
  current, i: shortint;
  key: char;
  Ready1,Ready2,Ready3: boolean;

  menu: array[0..4] of string = (
    '1. Ввод пределов',
    '2. Шаг интегрирования',
    '3. Вычислить площадь',
    '4. Абсолютная и относительная погрешности',
    '5. Выход'
  );

begin
  current := 0;
  S := 0;
  Ready1:= False;
  Ready2 := False;
  Ready3 := False;
  
  repeat
    repeat
      ClrScr;
      TextColor(White);
      Writeln('Приветствуем вас в нашей подпрограмме по подсчёту площади фигуры под графиком');
      Writeln('Ваша функция: y=2x^3 - 2x^2 -3x + 12');
      Writeln(' ');
      Writeln(' ');
      Writeln('Выберите то, что хотите');
      Writeln(' ');

      i := 0;
      while i <= 4 do
      begin
        if i = current then
        begin
          TextColor(Yellow);
          Writeln(' > ', menu[i], ' < ');
        end
        else
        begin
          TextColor(White);
          Writeln('   ', menu[i]);
        end;
        i := i + 1;
      end;

      key := ReadKey;
      if key = #0 then
      begin
        key := ReadKey;
        case key of
          #38: begin
                 current := current - 1;
                 if current = -1 then current := 4;
               end;
          #40: begin
                 current := current + 1;
                 if current = 5 then current := 0;
               end;
        end;
      end;
    until key = #13;

    ClrScr;
    TextColor(White);

    case current of
      0:
    begin
      Ready1:=False;
      try
      Readln(x1, x2);
      if x1 > x2 then
      begin
      perehod := x1;
      x1 := x2;
      x2 := perehod;
      end;

      if x1 >= -1.77 then
      begin
      ready1:=True;
      end
      else
        Writeln('Есть участок, где функция ниже оси X');
      except
        writeln('Не то');
      end;
      Ready3 := False;
      end;
      
      1:
    begin
    Ready2 := False;
    Writeln('Введите шаг');
    try
    Readln(n);
    if (n > 0) and (n mod 2 = 0) then
      begin
      ready2:=True;
      end
    else
      Writeln('Шаг должно быть числом положительным и быть кратным двум');
  except
    Writeln('Не то');
  end;
  Ready3:=False;
end;
      
      2:
      if (Ready1 and Ready2) then
      begin
        S := Ploshad(x1,x2,n,ready3);
        Writeln('Площадь по Симпсону: ',S);
        end
      else
         Writeln('Выполните предыдущие шаги');
         
      
      3: 
      if (Ready1 and Ready2 and Ready3) then
        Pogreshnost(x1, x2, S)
      else
        Writeln('Выполните предыдущие шаги');
    end;

    if current <> 4 then
    begin
      Writeln;
      Writeln('Нажмите любую клавишу, чтобы вернуться в меню...');
      key := ReadKey;
    end;
  until current = 4;
end.