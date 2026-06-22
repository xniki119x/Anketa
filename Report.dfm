object FormReport: TFormReport
  Left = 0
  Top = 0
  Caption = #1054#1090#1095#1105#1090
  ClientHeight = 116
  ClientWidth = 469
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 19
  object Label1: TLabel
    Left = 88
    Top = 8
    Width = 66
    Height = 19
    Caption = #1050#1074#1072#1088#1090#1072#1083':'
  end
  object Label2: TLabel
    Left = 281
    Top = 8
    Width = 32
    Height = 19
    Caption = #1043#1086#1076':'
  end
  object Label3: TLabel
    Left = 16
    Top = 8
    Width = 55
    Height = 19
    Caption = #1055#1077#1088#1080#1086#1076
  end
  object Button1: TButton
    Left = 8
    Top = 41
    Width = 451
    Height = 32
    Caption = #1057#1086#1079#1076#1072#1090#1100' '#1086#1090#1095#1105#1090' '#1087#1086' '#1079#1072#1087#1086#1083#1085#1077#1085#1085#1099#1084' '#1072#1085#1082#1077#1090#1072#1084
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 8
    Top = 79
    Width = 451
    Height = 32
    Caption = #1057#1086#1079#1076#1072#1090#1100' '#1086#1090#1095#1105#1090' '#1087#1086' '#1085#1077' '#1087#1088#1086#1081#1076#1077#1085#1085#1099#1084' '#1072#1085#1082#1077#1090#1072#1084
    TabOrder = 1
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 8
    Top = 117
    Width = 451
    Height = 32
    Caption = #1057#1086#1079#1076#1072#1090#1100' '#1086#1090#1095#1105#1090' '#1087#1086' '#1085#1077' '#1087#1088#1086#1081#1076#1077#1085#1085#1099#1084' '#1072#1085#1082#1077#1090#1072#1084' '#1088#1072#1073#1086#1090#1085#1080#1082#1086#1074
    TabOrder = 2
  end
  object Button4: TButton
    Left = 8
    Top = 155
    Width = 451
    Height = 32
    Caption = #1057#1086#1079#1076#1072#1090#1100' '#1086#1090#1095#1105#1090' '#1087#1086' '#1085#1077' '#1087#1088#1086#1081#1076#1077#1085#1085#1099#1084' '#1072#1085#1082#1077#1090#1072#1084' '#1088#1091#1082#1086#1074#1086#1076#1080#1090#1077#1083#1077#1081
    TabOrder = 3
  end
  object ComboBox1: TComboBox
    Left = 160
    Top = 8
    Width = 115
    Height = 27
    ItemHeight = 19
    TabOrder = 4
    Items.Strings = (
      'I'
      'II'
      'III'
      'IV'
      #1047#1072' '#1074#1077#1089#1100' '#1075#1086#1076)
  end
  object Edit1: TEdit
    Left = 338
    Top = 8
    Width = 121
    Height = 27
    TabOrder = 5
    Text = '2026'
  end
  object OraSession1: TOraSession
    Left = 608
  end
  object OraQuery1: TOraQuery
    Session = OraSession1
    Left = 576
  end
end
