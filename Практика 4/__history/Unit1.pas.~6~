
unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, Grids, ComCtrls;

type
  TForm1 = class(TForm)
    Label1: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Button1: TButton;
    StringGrid1: TStringGrid;
    UpDown1: TUpDown;
    UpDown3: TUpDown;
    UpDown2: TUpDown;
    Button2: TButton;
    Label2: TLabel;
    Label3: TLabel;


    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure StringGrid1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Label3Click(Sender: TObject);

  private
    procedure Razmetka;
    procedure Uvyod;
    function Proverka: Boolean;
  end;

var
  Form1: TForm1;

implementation

uses Unit2;

{$R *.dfm}

const
  L = 5;       // количество наименований изделий
  Max = 100;   // максимальный размер партии
  X = 5;       // шаг изменения партии

  // трудоемкость изготовления единицы каждого вида изделия, мин
  t: array[1..L] of Extended = (23, 17.5, 7.5, 18.7, 13.4);

var
  // исходные параметры
  F: Extended;     // время цикла безлюдной работы ГПС, мин
  dF: Extended;    // допустимая недогрузка, %
  Cp: Integer;     // число станков в ГПС

  // рабочие переменные
  N: array[1..L] of Integer;  // размеры партий запуска
  s: Integer;                 // номер строки таблицы

{--------------------------------------------------------------}
procedure TForm1.Button2Click(Sender: TObject);
begin

begin
  Form2.Show;
end;
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  i: Integer;
begin
  Caption := 'Формирование вариантов сменного задания';

  Edit1.Text := '480';
  Edit2.Text := '1';
  Edit3.Text := '5';

  with StringGrid1 do
  begin
    FixedRows := 1;
    FixedCols := 0;

    RowCount := 2;
    ColCount := L + 2;

    DefaultColWidth := 42;
    DefaultRowHeight := 22;

    // Ширина столбца с номером варианта
    ColWidths[0] := 38;

    // Ширина столбцов N1-N5
    for i := 1 to L do
      ColWidths[i] := 42;

    // Ширина столбца Nсум
    ColWidths[L + 1] := 52;
  end;

  Razmetka;
end;

procedure TForm1.Label3Click(Sender: TObject);
begin

end;

{--------------------------------------------------------------}
procedure TForm1.Razmetka;
var
  i: Integer;
begin
  with StringGrid1 do
  begin
    Cells[0, 0] := '№№';

    for i := 1 to L do
      Cells[i, 0] := 'N' + IntToStr(i);

    Cells[L + 1, 0] := 'Nсум';
  end;
end;

procedure TForm1.StringGrid1Click(Sender: TObject);
begin

end;

{--------------------------------------------------------------}
procedure TForm1.Uvyod;
var
  Nsum, i: Integer;
begin
  Nsum := 0;

  for i := 1 to L do
    Nsum := Nsum + N[i];

  Inc(s);

  if s >= StringGrid1.RowCount then
    StringGrid1.RowCount := s + 1;

  StringGrid1.Cells[0, s] := IntToStr(s);

  for i := 1 to L do
    StringGrid1.Cells[i, s] := IntToStr(N[i]);

  StringGrid1.Cells[L + 1, s] := IntToStr(Nsum);
end;

{--------------------------------------------------------------}
function TForm1.Proverka: Boolean;
var
  SumTrud: Extended;
  i: Integer;
begin
  // расчет суммарной трудоемкости варианта
  SumTrud := 0;

  for i := 1 to L do
    SumTrud := SumTrud + t[i] * N[i];

  // проверка границ загрузки ГПС
  Result :=
    ((F * Cp * (1 - dF / 100)) <= SumTrud) and
    (SumTrud <= (F * Cp));
end;

{--------------------------------------------------------------}
procedure TForm1.Button1Click(Sender: TObject);
var
  i, k: Integer;
begin
  // считывание времени цикла
  if not TryStrToFloat(Trim(Edit1.Text), F) then
  begin
    ShowMessage('Введите корректное значение времени цикла F.');
    Edit1.SetFocus;
    Exit;
  end;

  // считывание допустимой недогрузки
  if not TryStrToFloat(Trim(Edit2.Text), dF) then
  begin
    ShowMessage('Введите корректное значение недогрузки dF.');
    Edit2.SetFocus;
    Exit;
  end;

  // считывание числа станков
  if not TryStrToInt(Trim(Edit3.Text), Cp) then
  begin
    ShowMessage('Введите целое число станков Cp.');
    Edit3.SetFocus;
    Exit;
  end;

  // проверка исходных данных
  if F <= 0 then
  begin
    ShowMessage('Время цикла F должно быть больше нуля.');
    Edit1.SetFocus;
    Exit;
  end;

  if (dF < 0) or (dF > 100) then
  begin
    ShowMessage('Недогрузка dF должна находиться в диапазоне от 0 до 100%.');
    Edit2.SetFocus;
    Exit;
  end;

  if Cp <= 0 then
  begin
    ShowMessage('Число станков Cp должно быть больше нуля.');
    Edit3.SetFocus;
    Exit;
  end;

  // очистка таблицы перед новым расчетом
  s := 0;
  StringGrid1.RowCount := 2;
  Razmetka;

  // присвоение начальных значений партий
  for i := 1 to L do
    N[i] := 0;

  i := 1;

  // перебор вариантов сменного задания
  repeat
    while N[i] < Max do
    begin
      // увеличение размера партии
      N[i] := N[i] + X;

      // обнуление предыдущих партий
      if i > 1 then
        for k := i - 1 downto 1 do
          N[k] := 0;

      // проверка варианта и вывод подходящего результата
      if Proverka then
        Uvyod;

      // возврат к первому наименованию
      i := 1;
    end;

    // переход к следующему наименованию
    Inc(i);

  until i > L;

  // сообщение при отсутствии подходящих вариантов
  if s = 0 then
    ShowMessage('Подходящие варианты сменного задания не найдены.');
end;

end.

