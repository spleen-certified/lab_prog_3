program IntegralCalculation;

const
  EPS = 1e-6;

var
  a, b, h: real;
  n: integer;
  choice: char;

function f(x: real): real;
begin
  f := 2 * power(x, 3) + 4 * x + 4;
end;

procedure InputLimits(var a, b: real);
begin
  writeln('Введите пределы интегрирования:');
  write('Нижний предел (a): ');
  readln(a);
  write('Верхний предел (b): ');
  readln(b);

  if a > b then
  begin
    writeln('Внимание: нижний предел больше верхнего. Пределы будут поменяны местами.');
    swap(a, b);
  end;
end;

function RightRectanglesIntegral(a, b: real; n: integer): real;
var
  i: integer;
  x, sum, h: real;
begin
  h := (b - a) / n;
  sum := 0;
  
  for i := 1 to n do
  begin
    x := a + i * h;
    sum := sum + f(x);
  end;
  
  RightRectanglesIntegral := sum * h;
end;

procedure CalculateIntegral;
var
  n1, n2: integer;
  I1, I2, error: real;
begin
  if b <= a then
  begin
    writeln('Ошибка: некорректные пределы интегрирования!');
    exit;
  end;
  
  writeln('Вычисление интеграла методом правых прямоугольников');
  writeln('===================================================');

  n1 := 100;
  I1 := RightRectanglesIntegral(a, b, n1);
  writeln('При n = ', n1, ': S = ', I1:0:6);

  n2 := 1000;
  I2 := RightRectanglesIntegral(a, b, n2);
  writeln('При n = ', n2, ': S = ', I2:0:6);

  error := abs(I2 - I1);
  writeln('Оценка погрешности: ', error:0:6);
  writeln('Уточненное значение: ', I2:0:6);
end;

procedure FindIntersections;
var
  x, step, y1, y2: real;
  found: boolean;
begin
  writeln('Поиск пересечений с осью OX (f(x) = 0)');
  writeln('======================================');
  
  found := false;
  x := -10;
  step := 0.1;
  
  while x <= 10 do
  begin
    y1 := f(x);
    y2 := f(x + step);

    if y1 * y2 <= 0 then
    begin
      writeln('Найден корень вблизи x = ', (x + x + step)/2:0:4);
      found := true;
    end;
    
    x := x + step;
  end;
  
  if not found then
    writeln('Пересечений с осью OX не найдено в диапазоне [-10, 10]');
  
  writeln;
  writeln('Примечание: положительная часть по оси OY соответствует f(x) > 0');
  writeln('Площадь вычисляется для участков, где функция положительна');
end;

procedure ShowFunctionValues;
var
  x, step: real;
begin
  writeln('Значения функции f(x) = 2x^3 + 4x + 4');
  writeln('====================================');
  writeln('   x      f(x)');
  writeln('----------------');
  
  x := a;
  step := (b - a) / 10;
  
  while x <= b + step/2 do
  begin
    writeln(x:6:2, '   ', f(x):8:4);
    x := x + step;
  end;
end;

procedure ShowMenu;
begin
  writeln;
  writeln('╔══════════════════════════════════════════════╗');
  writeln('║   ВЫЧИСЛЕНИЕ ПЛОЩАДИ ПОД КРИВОЙ             ║');
  writeln('║   f(x) = 2x³ + 4x + 4                       ║');
  writeln('╠══════════════════════════════════════════════╣');
  writeln('║ 1. Ввести новые пределы интегрирования      ║');
  writeln('║ 2. Вычислить площадь (интеграл)             ║');
  writeln('║ 3. Найти пересечения с осью OX              ║');
  writeln('║ 4. Показать значения функции                ║');
  writeln('║ 5. Показать текущие пределы                 ║');
  writeln('║ 0. Выход                                    ║');
  writeln('╚══════════════════════════════════════════════╝');
  writeln;
  write('Выберите пункт меню: ');
end;

begin
  writeln('Программа вычисления площади под кривой');
  writeln('f(x) = 2x^3 + 4x + 4');
  writeln('========================================');

  a := 0;
  b := 2;
  writeln('Начальные пределы интегрирования: a = ', a:0:2, ', b = ', b:0:2);
  
  repeat
    ShowMenu;
    readln(choice);
    writeln;
    
    case choice of
      '1': begin
             InputLimits(a, b);
             writeln('Новые пределы установлены: a = ', a:0:2, ', b = ', b:0:2);
           end;
           
      '2': begin
             if a = b then
               writeln('Пределы интегрирования равны. Площадь равна 0.')
             else
               CalculateIntegral;
           end;
           
      '3': FindIntersections;
           
      '4': begin
             if a = b then
               writeln('Введите разные пределы интегрирования (пункт 1 меню)')
             else
               ShowFunctionValues;
           end;
           
      '5': writeln('Текущие пределы интегрирования: a = ', a:0:2, ', b = ', b:0:2);
           
      '0': writeln('Завершение работы программы...');
           
      else writeln('Неверный выбор! Пожалуйста, выберите пункт от 0 до 5.');
    end;
    
    if choice <> '0' then
    begin
      writeln;
      write('Нажмите Enter для продолжения...');
      readln;
    end;
    
  until choice = '0';
end.