object FrmCalculadora: TFrmCalculadora
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Calculadora'
  ClientHeight = 477
  ClientWidth = 500
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object PnPrincipal: TPanel
    Left = 0
    Top = 0
    Width = 500
    Height = 477
    Align = alClient
    Color = clGray
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 496
    ExplicitHeight = 476
    object edtResultado: TEdit
      Left = 8
      Top = 8
      Width = 393
      Height = 73
      TabStop = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -48
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      NumbersOnly = True
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object cbOperacoes: TComboBox
      Left = 407
      Top = 8
      Width = 82
      Height = 73
      Cursor = crHandPoint
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -48
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      Items.Strings = (
        ' + '
        ' - '
        ' X '
        ' / ')
    end
    object btnNumero9: TBitBtn
      Left = 280
      Top = 96
      Width = 121
      Height = 65
      Cursor = crHandPoint
      Caption = '9'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -37
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
    end
    object btnNumero8: TBitBtn
      Left = 144
      Top = 96
      Width = 121
      Height = 65
      Cursor = crHandPoint
      Caption = '8'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -37
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object btnNumero7: TBitBtn
      Left = 8
      Top = 96
      Width = 121
      Height = 65
      Cursor = crHandPoint
      Caption = '7'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -37
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
    end
    object btnLimpar: TBitBtn
      Left = 8
      Top = 424
      Width = 393
      Height = 41
      Cursor = crHandPoint
      Caption = 'Limpar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -35
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
    end
    object btnIgual: TBitBtn
      Left = 280
      Top = 353
      Width = 121
      Height = 65
      Cursor = crHandPoint
      Caption = '='
      Default = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -37
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
    end
    object btnNumero0: TBitBtn
      Left = 144
      Top = 353
      Width = 121
      Height = 65
      Cursor = crHandPoint
      Caption = '0'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -37
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
    end
    object btnNumero1: TBitBtn
      Left = 8
      Top = 267
      Width = 121
      Height = 65
      Cursor = crHandPoint
      Caption = '1'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -37
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
    end
    object btnNumero2: TBitBtn
      Left = 144
      Top = 267
      Width = 121
      Height = 65
      Cursor = crHandPoint
      Caption = '2'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -37
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
    end
    object btnNumero3: TBitBtn
      Left = 280
      Top = 267
      Width = 121
      Height = 65
      Cursor = crHandPoint
      Caption = '3'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -37
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
    end
    object btnNumero4: TBitBtn
      Left = 8
      Top = 181
      Width = 121
      Height = 65
      Cursor = crHandPoint
      Caption = '4'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -37
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
    end
    object btnNumero5: TBitBtn
      Left = 144
      Top = 181
      Width = 121
      Height = 65
      Cursor = crHandPoint
      Caption = '5'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -37
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 12
    end
    object btnNumero6: TBitBtn
      Left = 280
      Top = 181
      Width = 121
      Height = 65
      Cursor = crHandPoint
      Caption = '6'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -37
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 13
    end
    object btnVirgula: TBitBtn
      Left = 8
      Top = 353
      Width = 121
      Height = 65
      Cursor = crHandPoint
      Caption = ','
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -37
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 14
    end
  end
end
