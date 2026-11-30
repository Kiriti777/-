object Form1: TForm1
  Left = 323
  Top = 125
  Caption = 'Form1'
  ClientHeight = 636
  ClientWidth = 751
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 13
  object Label1: TLabel
    Left = 208
    Top = 64
    Width = 215
    Height = 13
    Caption = #1042#1088#1077#1084#1103' '#1094#1080#1082#1083#1072' '#1073#1077#1079#1083#1102#1076#1085#1086#1081' '#1088#1072#1073#1086#1090#1099' '#1043#1055#1057', '#1084#1080#1085
  end
  object Label2: TLabel
    Left = 208
    Top = 128
    Width = 138
    Height = 13
    Caption = #1044#1086#1087#1091#1089#1090#1080#1084#1072#1103' '#1085#1077#1076#1086#1075#1088#1091#1079#1082#1072', %'
  end
  object Label3: TLabel
    Left = 208
    Top = 168
    Width = 109
    Height = 13
    Caption = #1063#1080#1089#1083#1086' '#1089#1090#1072#1085#1082#1086#1074' '#1074' '#1043#1055#1057
  end
  object Button1: TButton
    Left = 232
    Top = 208
    Width = 305
    Height = 25
    Caption = #1057#1092#1086#1088#1084#1080#1088#1086#1074#1072#1090#1100' '#1074#1072#1088#1080#1072#1085#1090#1099' '#1089#1084#1077#1085#1085#1086#1075#1086' '#1079#1072#1076#1072#1085#1080#1103
    TabOrder = 0
    OnClick = Button1Click
  end
  object Edit1: TEdit
    Left = 448
    Top = 80
    Width = 121
    Height = 21
    TabOrder = 1
    Text = '0'
  end
  object Edit2: TEdit
    Left = 448
    Top = 128
    Width = 121
    Height = 21
    TabOrder = 2
    Text = '0'
  end
  object Edit3: TEdit
    Left = 448
    Top = 168
    Width = 121
    Height = 21
    TabOrder = 3
    Text = '0'
  end
  object StringGrid1: TStringGrid
    Left = 160
    Top = 239
    Width = 481
    Height = 193
    ColCount = 7
    TabOrder = 4
    OnClick = StringGrid1Click
  end
  object UpDown1: TUpDown
    Left = 569
    Top = 80
    Width = 16
    Height = 21
    Associate = Edit1
    TabOrder = 5
  end
  object UpDown3: TUpDown
    Left = 569
    Top = 128
    Width = 16
    Height = 21
    Associate = Edit2
    TabOrder = 6
  end
  object UpDown2: TUpDown
    Left = 569
    Top = 168
    Width = 16
    Height = 21
    Associate = Edit3
    TabOrder = 7
  end
  object Button2: TButton
    Left = 288
    Top = 448
    Width = 209
    Height = 25
    Caption = #1057#1090#1072#1090#1080#1089#1090#1080#1095#1077#1089#1082#1072#1103' '#1086#1073#1088#1072#1073#1086#1090#1082#1072
    TabOrder = 8
    OnClick = Button2Click
  end
end
