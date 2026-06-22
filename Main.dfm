object FormMain: TFormMain
  Left = 0
  Top = 0
  Caption = #1040#1085#1082#1077#1090#1072
  ClientHeight = 600
  ClientWidth = 800
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Main'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 18
  object LabelFullName: TLabel
    Left = 8
    Top = 38
    Width = 41
    Height = 19
    Caption = #1060#1048#1054':'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object Label3: TLabel
    Left = 111
    Top = 8
    Width = 127
    Height = 19
    Caption = #1050#1086#1085#1090#1088#1072#1082#1090#1085#1099#1081' '#8470':'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 8
    Top = 8
    Width = 32
    Height = 19
    Caption = #1043#1086#1076':'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object LabelJob: TLabel
    Left = 8
    Top = 63
    Width = 88
    Height = 19
    Caption = #1044#1086#1083#1078#1085#1086#1089#1090#1100':'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object LabelDept: TLabel
    Left = 8
    Top = 88
    Width = 119
    Height = 19
    Caption = #1055#1086#1076#1088#1072#1079#1076#1077#1083#1077#1085#1080#1077':'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object LabelTheme: TLabel
    Left = 8
    Top = 113
    Width = 192
    Height = 19
    Caption = #1053#1072#1079#1074#1072#1085#1080#1077' '#1091#1095#1077#1073#1085#1086#1075#1086' '#1082#1091#1088#1089#1072':'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object LabelInst: TLabel
    Left = 8
    Top = 138
    Width = 141
    Height = 19
    Caption = #1052#1077#1089#1090#1086' '#1087#1088#1086#1074#1077#1076#1077#1085#1080#1103':'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object Label8: TLabel
    Left = 8
    Top = 163
    Width = 78
    Height = 19
    Caption = #1054#1073#1091#1095#1077#1085#1080#1103':'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object ComboBox1: TComboBox
    Left = 46
    Top = 5
    Width = 59
    Height = 27
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ItemHeight = 19
    ParentFont = False
    TabOrder = 0
    Text = '2026'
  end
  object Edit_NCON_ID: TEdit
    Left = 244
    Top = 5
    Width = 69
    Height = 27
    Hint = 'hcon id'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
  end
  object ListBox1: TListBox
    Left = 8
    Top = 188
    Width = 784
    Height = 350
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ItemHeight = 19
    ParentFont = False
    TabOrder = 2
    OnClick = ListBox1Click
  end
  object Button3: TButton
    Left = 319
    Top = 5
    Width = 187
    Height = 27
    Caption = #1053#1072#1081#1090#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnClick = Button3Click
  end
  object ButtonStartAnketa: TButton
    Left = 8
    Top = 544
    Width = 784
    Height = 48
    Caption = #1055#1088#1086#1081#1090#1080' '#1072#1085#1082#1077#1090#1091
    Enabled = False
    TabOrder = 4
    OnClick = ButtonStartAnketaClick
  end
  object OraSession1: TOraSession
    Left = 696
    Top = 512
  end
  object OraQuery1: TOraQuery
    Session = OraSession1
    FetchRows = 10
    Left = 728
    Top = 512
  end
  object ConnectDialog1: TConnectDialog
    Caption = 'Connect'
    ConnectButton = 'Connect'
    CancelButton = 'Cancel'
    Server.Caption = 'Server'
    Server.Visible = True
    Server.Order = 1
    UserName.Caption = 'User Name'
    UserName.Visible = True
    UserName.Order = 2
    Password.Caption = 'Password'
    Password.Visible = True
    Password.Order = 3
    Home.Caption = 'Home Name'
    Home.Visible = False
    Home.Order = 0
    Direct.Caption = 'Direct'
    Direct.Visible = False
    Direct.Order = 6
    Schema.Caption = 'Schema'
    Schema.Visible = False
    Schema.Order = 4
    Role.Caption = 'Connect Mode'
    Role.Visible = False
    Role.Order = 5
    Left = 760
    Top = 512
  end
  object MainMenu1: TMainMenu
    Left = 664
    Top = 512
    object N1231: TMenuItem
      Caption = #1054#1090#1095#1105#1090
      OnClick = N1231Click
    end
  end
end
