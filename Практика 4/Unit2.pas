
unit Unit2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls,
  Forms, Dialogs, StdCtrls, Grids, ComCtrls, System.Math,
  VCLTee.Chart, VCLTee.TeEngine, VCLTee.Series, Vcl.ExtCtrls, VCLTee.TeeProcs;

type
  TForm2 = class(TForm)
    StringGrid1: TStringGrid;
    StringGrid2: TStringGrid;
    Chart1: TChart;
    Chart2: TChart;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;


    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);

  private
    FValues: array of Integer;
    FFrequency: array of Integer;
    FProbability: array of Double;
    FCumulative: array of Double;

    FMin: Integer;
    FMax: Integer;
    FIntervals: Integer;
    FDelta: Double;
    FCapacity: Integer;
    FCalculated: Boolean;

    FBarSeries: TBarSeries;
    FDistributionSeries: TLineSeries;
    FCumulativeSeries: TLineSeries;
    FTargetSeries: TLineSeries;
    FCapacitySeries: TLineSeries;

  end;

var
  Form2: TForm2;

implementation

uses Unit1;

{$R *.dfm}

const
  SourceSumColumn = 6;


// ---------------------------------------------------------
// ИНИЦИАЛИЗАЦИЯ ФОРМЫ
// ---------------------------------------------------------

procedure TForm2.FormCreate(Sender: TObject);
begin
  Caption := 'Статистическая обработка и расчет емкости склада';

  Edit1.Text := '';
  Edit2.Text := '';
  Edit3.Text := '10';
  Edit4.Text := '5';

  FCalculated := False;
  FCapacity := 0;

  StringGrid1.ColCount := 2;
  StringGrid1.RowCount := 2;
  StringGrid1.FixedRows := 1;
  StringGrid1.FixedCols := 0;

  StringGrid1.Cells[0, 0] := '№ варианта';
  StringGrid1.Cells[1, 0] := 'A[i]';

  StringGrid2.ColCount := 6;
  StringGrid2.RowCount := 2;
  StringGrid2.FixedRows := 1;
  StringGrid2.FixedCols := 0;

  StringGrid2.Cells[0, 0] := 'Интервал';
  StringGrid2.Cells[1, 0] := 'Начало';
  StringGrid2.Cells[2, 0] := 'Конец';
  StringGrid2.Cells[3, 0] := 'Частота';
  StringGrid2.Cells[4, 0] := 'Вероятность';
  StringGrid2.Cells[5, 0] := 'Накопл.';

  // Настройка первого графика

  Chart1.View3D := False;
  Chart1.Title.Text.Clear;
  Chart1.Title.Text.Add('Гистограмма и кривая распределения');
  Chart1.Legend.Visible := True;

  FBarSeries := TBarSeries.Create(Self);
  FBarSeries.Title := 'Частота';
  FBarSeries.SeriesColor := clRed;
  FBarSeries.Marks.Visible := False;
  Chart1.AddSeries(FBarSeries);

  FDistributionSeries := TLineSeries.Create(Self);
  FDistributionSeries.Title := 'Кривая распределения';
  FDistributionSeries.SeriesColor := clGreen;
  FDistributionSeries.LinePen.Width := 2;
  FDistributionSeries.Pointer.Visible := True;
  Chart1.AddSeries(FDistributionSeries);

  // Настройка второго графика

  Chart2.View3D := False;
  Chart2.Title.Text.Clear;
  Chart2.Title.Text.Add('Кривая накопленной вероятности');
  Chart2.Legend.Visible := True;

  FCumulativeSeries := TLineSeries.Create(Self);
  FCumulativeSeries.Title := 'Накопленная вероятность';
  FCumulativeSeries.SeriesColor := clBlue;
  FCumulativeSeries.LinePen.Width := 2;
  FCumulativeSeries.Pointer.Visible := True;
  Chart2.AddSeries(FCumulativeSeries);

  FTargetSeries := TLineSeries.Create(Self);
  FTargetSeries.Title := 'Требуемая вероятность';
  FTargetSeries.SeriesColor := clGreen;
  FTargetSeries.LinePen.Width := 2;
  Chart2.AddSeries(FTargetSeries);

  FCapacitySeries := TLineSeries.Create(Self);
  FCapacitySeries.Title := 'Емкость склада';
  FCapacitySeries.SeriesColor := clRed;
  FCapacitySeries.LinePen.Width := 2;
  Chart2.AddSeries(FCapacitySeries);
end;


// ---------------------------------------------------------
// BUTTON 1. ПЕРЕНОС ДАННЫХ С FORM1
// ---------------------------------------------------------

procedure TForm2.Button1Click(Sender: TObject);
var
  i, SZ: Integer;
  Value: Integer;
begin
  SZ := Form1.StringGrid1.RowCount - 1;

  if SZ <= 0 then
  begin
    ShowMessage('Сначала сформируйте варианты на Form1.');
    Exit;
  end;

  SetLength(FValues, SZ);
  StringGrid1.RowCount := SZ + 1;

  for i := 1 to SZ do
  begin
    if not TryStrToInt(
      Trim(Form1.StringGrid1.Cells[SourceSumColumn, i]), Value) then
    begin
      ShowMessage('Ошибка чтения строки ' + IntToStr(i));
      Exit;
    end;

    FValues[i - 1] := Value;

    StringGrid1.Cells[0, i] := IntToStr(i);
    StringGrid1.Cells[1, i] := IntToStr(Value);
  end;

  FCalculated := False;
  FCapacity := 0;

  StringGrid2.RowCount := 2;

  Chart1.Series[0].Clear;
  Chart1.Series[1].Clear;
  Chart2.Series[0].Clear;
  Chart2.Series[1].Clear;
  Chart2.Series[2].Clear;

  Edit1.Clear;
  Edit2.Clear;

  ShowMessage('Перенесено вариантов: ' + IntToStr(SZ));
end;


// ---------------------------------------------------------
// BUTTON 2. ПОИСК MIN И MAX
// ---------------------------------------------------------

procedure TForm2.Button2Click(Sender: TObject);
var
  i: Integer;
begin
  if Length(FValues) = 0 then
  begin
    ShowMessage('Сначала выполните перенос данных кнопкой 1.');
    Exit;
  end;

  FMin := FValues[0];
  FMax := FValues[0];

  for i := 0 to High(FValues) do
  begin
    if FValues[i] < FMin then
      FMin := FValues[i];

    if FValues[i] > FMax then
      FMax := FValues[i];
  end;

  Edit1.Text := IntToStr(FMin);
  Edit2.Text := IntToStr(FMax);

  FCalculated := False;

  ShowMessage(
    'Min = ' + IntToStr(FMin) +
    #13#10 +
    'Max = ' + IntToStr(FMax)
  );
end;


// ---------------------------------------------------------
// BUTTON 3. СТАТИСТИЧЕСКАЯ ОБРАБОТКА
// ---------------------------------------------------------

procedure TForm2.Button3Click(Sender: TObject);
var
  i, j, Index, SZ: Integer;
  SumProbability: Double;
  StartValue, EndValue: Double;
begin
  if Length(FValues) = 0 then
  begin
    ShowMessage('Сначала выполните перенос данных.');
    Exit;
  end;

  if Edit1.Text = '' then
  begin
    ShowMessage('Сначала найдите Min и Max.');
    Exit;
  end;

  if not TryStrToInt(Trim(Edit3.Text), FIntervals) then
  begin
    ShowMessage('Введите количество интервалов.');
    Exit;
  end;

  if (FIntervals < 1) or (FIntervals > 100) then
  begin
    ShowMessage('Количество интервалов должно быть от 1 до 100.');
    Exit;
  end;

  SZ := Length(FValues);

  if FMax = FMin then
    FDelta := 1
  else
    FDelta := (FMax - FMin) / FIntervals;

  SetLength(FFrequency, FIntervals);
  SetLength(FProbability, FIntervals);
  SetLength(FCumulative, FIntervals);

  for j := 0 to FIntervals - 1 do
  begin
    FFrequency[j] := 0;
    FProbability[j] := 0;
    FCumulative[j] := 0;
  end;

  // Подсчет частоты попадания в интервалы

  for i := 0 to SZ - 1 do
  begin
    if FMax = FMin then
      Index := 0
    else
      Index := Trunc((FValues[i] - FMin) / FDelta);

    if Index >= FIntervals then
      Index := FIntervals - 1;

    if Index < 0 then
      Index := 0;

    Inc(FFrequency[Index]);
  end;

  // Расчет вероятности и накопленной вероятности

  SumProbability := 0;

  for j := 0 to FIntervals - 1 do
  begin
    FProbability[j] := FFrequency[j] / SZ;
    SumProbability := SumProbability + FProbability[j];
    FCumulative[j] := SumProbability;
  end;

  // Заполнение таблицы

  StringGrid2.RowCount := FIntervals + 1;

  for j := 0 to FIntervals - 1 do
  begin
    StartValue := FMin + FDelta * j;
    EndValue := FMin + FDelta * (j + 1);

    if j = FIntervals - 1 then
      EndValue := FMax;

    StringGrid2.Cells[0, j + 1] := IntToStr(j + 1);
    StringGrid2.Cells[1, j + 1] := FormatFloat('0.00', StartValue);
    StringGrid2.Cells[2, j + 1] := FormatFloat('0.00', EndValue);
    StringGrid2.Cells[3, j + 1] := IntToStr(FFrequency[j]);
    StringGrid2.Cells[4, j + 1] := FormatFloat('0.000', FProbability[j]);
    StringGrid2.Cells[5, j + 1] := FormatFloat('0.000', FCumulative[j]);
  end;

  FCalculated := True;
  FCapacity := 0;

  ShowMessage('Статистическая обработка завершена.');
end;


// ---------------------------------------------------------
// BUTTON 4. ПОСТРОЕНИЕ ГРАФИКОВ
// ---------------------------------------------------------

procedure TForm2.Button4Click(Sender: TObject);
var
  i: Integer;
  X: Double;
begin
  if not FCalculated then
  begin
    ShowMessage('Сначала выполните статистическую обработку.');
    Exit;
  end;

  FBarSeries.Clear;
  FDistributionSeries.Clear;
  FCumulativeSeries.Clear;
  FTargetSeries.Clear;
  FCapacitySeries.Clear;

  for i := 0 to FIntervals - 1 do
  begin
    X := FMin + FDelta * (i + 0.5);

    FBarSeries.AddXY(X, FFrequency[i]);
    FDistributionSeries.AddXY(X, FFrequency[i]);

    X := FMin + FDelta * (i + 1);
    FCumulativeSeries.AddXY(X, FCumulative[i] * 100);
  end;

  Chart1.BottomAxis.Title.Caption := 'Количество заготовок';
  Chart1.LeftAxis.Title.Caption := 'Частота';

  Chart2.BottomAxis.Title.Caption := 'Количество заготовок';
  Chart2.LeftAxis.Title.Caption := 'Накопленная вероятность, %';

  Chart2.LeftAxis.SetMinMax(0, 100);

  ShowMessage('Графики построены.');
end;


// ---------------------------------------------------------
// BUTTON 5. РАСЧЕТ ЕМКОСТИ СКЛАДА
// ---------------------------------------------------------

procedure TForm2.Button5Click(Sender: TObject);
var
  i: Integer;
  Risk: Double;
  TargetProbability: Double;
  UpperBoundary: Double;
begin
  if not FCalculated then
  begin
    ShowMessage('Сначала выполните статистическую обработку.');
    Exit;
  end;

  if not TryStrToFloat(Trim(Edit4.Text), Risk) then
  begin
    ShowMessage('Введите допустимый риск в процентах.');
    Exit;
  end;

  if (Risk <= 0) or (Risk >= 100) then
  begin
    ShowMessage('Риск должен быть от 0 до 100%.');
    Exit;
  end;

  TargetProbability := 1 - Risk / 100;

  FCapacity := FMax;

  if FMax = FMin then
    FCapacity := FMax
  else
  begin
    for i := 0 to FIntervals - 1 do
    begin
      if FCumulative[i] >= TargetProbability then
      begin
        UpperBoundary := FMin + FDelta * (i + 1);

        if UpperBoundary > FMax then
          UpperBoundary := FMax;

        FCapacity := Ceil(UpperBoundary);
        Break;
      end;
    end;
  end;

  // Горизонтальная линия требуемой вероятности
  FTargetSeries.Clear;
  FTargetSeries.AddXY(FMin, TargetProbability * 100);
  FTargetSeries.AddXY(FMax, TargetProbability * 100);

  // Вертикальная отметка емкости склада
  FCapacitySeries.Clear;
  FCapacitySeries.AddXY(FCapacity, 0);
  FCapacitySeries.AddXY(FCapacity, TargetProbability * 100);

  ShowMessage(
    'Допустимый риск: ' + FormatFloat('0.0', Risk) + '%' +
    #13#10 +
    'Требуемая вероятность: ' +
    FormatFloat('0.0', TargetProbability * 100) + '%' +
    #13#10 +
    'Расчетная емкость склада: ' + IntToStr(FCapacity)
  );
end;

end.

