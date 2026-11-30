object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'Form2'
  ClientHeight = 751
  ClientWidth = 1112
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Label1: TLabel
    Left = 423
    Top = 156
    Width = 34
    Height = 15
    Caption = 'Max ='
  end
  object Label2: TLabel
    Left = 258
    Top = 156
    Width = 32
    Height = 15
    Caption = 'Min ='
  end
  object Label3: TLabel
    Left = 40
    Top = 205
    Width = 132
    Height = 15
    Caption = '3. '#1056#1072#1079#1073#1080#1090#1100' (Min, Max) '#1085#1072
  end
  object Button1: TButton
    Left = 40
    Top = 24
    Width = 297
    Height = 25
    Caption = '1. '#1055#1086#1083#1091#1095#1080#1090#1100' '#1079#1085#1072#1095#1077#1085#1080#1103' '#1095#1080#1089#1083#1072' '#1079#1072#1075#1086#1090#1086#1074#1086#1082' A[i] '#1089' Form1'
    TabOrder = 0
    OnClick = Button1Click
  end
  object StringGrid1: TStringGrid
    Left = 40
    Top = 72
    Width = 457
    Height = 75
    ColCount = 13
    RowCount = 2
    TabOrder = 1
  end
  object Button2: TButton
    Left = 40
    Top = 152
    Width = 193
    Height = 25
    Caption = '2. '#1053#1072#1081#1090#1080' Min '#1080' Max '#1079#1085#1072#1095#1077#1085#1080#1103' A[i]'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Edit1: TEdit
    Left = 296
    Top = 153
    Width = 121
    Height = 23
    TabOrder = 3
  end
  object Edit2: TEdit
    Left = 463
    Top = 153
    Width = 121
    Height = 23
    TabOrder = 4
  end
  object Edit3: TEdit
    Left = 178
    Top = 202
    Width = 48
    Height = 23
    TabOrder = 5
  end
  object Button3: TButton
    Left = 239
    Top = 201
    Width = 271
    Height = 25
    Caption = #1080#1085#1090#1077#1088#1074#1072#1083#1086#1074', '#1088#1072#1089#1089#1095#1080#1090#1072#1090#1100' '#1095#1072#1089#1090#1086#1090#1091' '#1080' '#1074#1077#1088#1086#1103#1090#1085#1086#1089#1090#1100
    TabOrder = 6
    OnClick = Button3Click
  end
  object StringGrid2: TStringGrid
    Left = 40
    Top = 245
    Width = 320
    Height = 120
    ColCount = 6
    FixedCols = 0
    RowCount = 2
    TabOrder = 7
  end
  object Chart1: TChart
    Left = 607
    Top = 24
    Width = 400
    Height = 250
    Title.Text.Strings = (
      'TChart')
    TabOrder = 8
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = 13
  end
  object Chart2: TChart
    Left = 607
    Top = 312
    Width = 400
    Height = 250
    Title.Text.Strings = (
      'TChart')
    TabOrder = 9
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = 13
  end
  object Button4: TButton
    Left = 184
    Top = 408
    Width = 225
    Height = 25
    Caption = '4. '#1055#1086#1089#1090#1088#1086#1080#1090#1100' '#1075#1080#1089#1090#1086#1075#1088#1072#1084#1084#1091' '#1080' '#1075#1088#1072#1092#1080#1082#1080
    TabOrder = 10
    OnClick = Button4Click
  end
  object Button5: TButton
    Left = 185
    Top = 456
    Width = 224
    Height = 25
    Caption = '5. '#1054#1090#1084#1077#1090#1080#1090#1100' '#1105#1084#1082#1086#1089#1090#1100' '#1089#1082#1083#1072#1076#1072
    TabOrder = 11
    OnClick = Button5Click
  end
  object Edit4: TEdit
    Left = 304
    Top = 544
    Width = 121
    Height = 23
    TabOrder = 12
    Text = 'Edit4'
  end
end
