object Form3: TForm3
  Left = 0
  Top = 0
  Caption = 'Form3'
  ClientHeight = 749
  ClientWidth = 1297
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 153
    Height = 317
    Caption = 'Pre Processing'
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 258
      Width = 23
      Height = 13
      Caption = 'Awal'
    end
    object Label2: TLabel
      Left = 16
      Top = 285
      Width = 24
      Height = 13
      Caption = 'Akhir'
    end
    object Button1: TButton
      Left = 3
      Top = 24
      Width = 147
      Height = 57
      Caption = 'BPF ORDE 8 Butterworth'
      TabOrder = 0
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 3
      Top = 136
      Width = 147
      Height = 58
      Caption = 'Shannon'
      TabOrder = 1
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 3
      Top = 80
      Width = 147
      Height = 58
      Caption = 'Daubicis'
      TabOrder = 2
      OnClick = Button3Click
    end
    object Button5: TButton
      Left = 3
      Top = 192
      Width = 147
      Height = 57
      Caption = 'Segmentasi Kedua'
      TabOrder = 3
      OnClick = Button5Click
    end
    object Edit1: TEdit
      Left = 80
      Top = 255
      Width = 70
      Height = 21
      TabOrder = 4
      Text = '3185'
    end
    object Edit2: TEdit
      Left = 80
      Top = 282
      Width = 70
      Height = 21
      TabOrder = 5
      Text = '4685'
    end
  end
  object Chart1: TChart
    Left = 159
    Top = 0
    Width = 578
    Height = 169
    BackWall.Color = clWhite
    BackWall.Dark3D = False
    BackWall.Size = 8
    BackWall.Transparent = False
    Border.Visible = True
    BottomWall.Dark3D = False
    BottomWall.Size = 8
    Foot.Font.Color = clBlue
    LeftWall.Color = clWhite
    LeftWall.Dark3D = False
    LeftWall.Size = 8
    Legend.Font.Height = -13
    Legend.Font.Name = 'Times New Roman'
    Legend.Frame.Visible = False
    Legend.Shadow.HorizSize = 0
    Legend.Shadow.Transparency = 0
    Legend.Shadow.VertSize = 0
    Legend.Symbol.Pen.Visible = False
    Legend.Transparent = True
    Legend.Visible = False
    RightWall.Color = clWhite
    RightWall.Dark3D = False
    RightWall.Size = 8
    Title.Font.Color = clBlack
    Title.Font.Height = -16
    Title.Font.Name = 'Times New Roman'
    Title.Text.Strings = (
      'Sinyal Potong Heart Sound')
    BottomAxis.Axis.Width = 1
    BottomAxis.Grid.Color = clBlack
    BottomAxis.GridCentered = True
    BottomAxis.LabelsFormat.Font.Height = -13
    BottomAxis.LabelsFormat.Font.Name = 'Times New Roman'
    BottomAxis.MinorTicks.Visible = False
    BottomAxis.Ticks.Color = clBlack
    BottomAxis.TicksInner.Visible = False
    BottomAxis.Title.Caption = 'Time (s)'
    BottomAxis.Title.Font.Name = 'Times New Roman'
    DepthAxis.Axis.Width = 1
    DepthAxis.Grid.Color = clBlack
    DepthAxis.LabelsFormat.Font.Height = -13
    DepthAxis.LabelsFormat.Font.Name = 'Times New Roman'
    DepthAxis.MinorTicks.Visible = False
    DepthAxis.Ticks.Color = clBlack
    DepthAxis.TicksInner.Visible = False
    DepthAxis.Title.Font.Name = 'Times New Roman'
    DepthTopAxis.Axis.Width = 1
    DepthTopAxis.Grid.Color = clBlack
    DepthTopAxis.LabelsFormat.Font.Height = -13
    DepthTopAxis.LabelsFormat.Font.Name = 'Times New Roman'
    DepthTopAxis.MinorTicks.Visible = False
    DepthTopAxis.Ticks.Color = clBlack
    DepthTopAxis.TicksInner.Visible = False
    DepthTopAxis.Title.Font.Name = 'Times New Roman'
    LeftAxis.Axis.Width = 1
    LeftAxis.Grid.Color = clBlack
    LeftAxis.LabelsFormat.Font.Height = -13
    LeftAxis.LabelsFormat.Font.Name = 'Times New Roman'
    LeftAxis.MinorTicks.Visible = False
    LeftAxis.Ticks.Color = clBlack
    LeftAxis.TicksInner.Visible = False
    LeftAxis.Title.Caption = 'Amplitudo'
    LeftAxis.Title.Font.Name = 'Times New Roman'
    RightAxis.Axis.Width = 1
    RightAxis.Grid.Color = clBlack
    RightAxis.LabelsFormat.Font.Height = -13
    RightAxis.LabelsFormat.Font.Name = 'Times New Roman'
    RightAxis.MinorTicks.Visible = False
    RightAxis.Ticks.Color = clBlack
    RightAxis.TicksInner.Visible = False
    RightAxis.Title.Font.Name = 'Times New Roman'
    TopAxis.Axis.Width = 1
    TopAxis.Grid.Color = clBlack
    TopAxis.LabelsFormat.Font.Height = -13
    TopAxis.LabelsFormat.Font.Name = 'Times New Roman'
    TopAxis.MinorTicks.Visible = False
    TopAxis.Ticks.Color = clBlack
    TopAxis.TicksInner.Visible = False
    TopAxis.Title.Font.Name = 'Times New Roman'
    View3D = False
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 1
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = -2
    ColorPalette = (
      16711680
      65280
      16776960
      255
      16711935
      65535
      8388608
      32768
      8421376
      128
      8388736
      32896)
    object Series1: TLineSeries
      HoverElement = [heCurrent]
      Marks.Font.Height = -13
      Marks.Font.Name = 'Times New Roman'
      Marks.Transparent = True
      Marks.Arrow.Color = clBlack
      Marks.Callout.Arrow.Color = clBlack
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
  object Chart2: TChart
    Left = 159
    Top = 375
    Width = 578
    Height = 186
    BackWall.Color = clWhite
    BackWall.Dark3D = False
    BackWall.Size = 8
    BackWall.Transparent = False
    Border.Visible = True
    BottomWall.Dark3D = False
    BottomWall.Size = 8
    Foot.Font.Color = clBlue
    LeftWall.Color = clWhite
    LeftWall.Dark3D = False
    LeftWall.Size = 8
    Legend.Font.Height = -13
    Legend.Font.Name = 'Times New Roman'
    Legend.Frame.Visible = False
    Legend.Shadow.HorizSize = 0
    Legend.Shadow.Transparency = 0
    Legend.Shadow.VertSize = 0
    Legend.Symbol.Pen.Visible = False
    Legend.Transparent = True
    Legend.Visible = False
    RightWall.Color = clWhite
    RightWall.Dark3D = False
    RightWall.Size = 8
    Title.Font.Color = clBlack
    Title.Font.Height = -16
    Title.Font.Name = 'Times New Roman'
    Title.Text.Strings = (
      'Daubicis Skala 5')
    BottomAxis.Axis.Width = 1
    BottomAxis.Grid.Color = clBlack
    BottomAxis.GridCentered = True
    BottomAxis.LabelsFormat.Font.Height = -13
    BottomAxis.LabelsFormat.Font.Name = 'Times New Roman'
    BottomAxis.MinorTicks.Visible = False
    BottomAxis.Ticks.Color = clBlack
    BottomAxis.TicksInner.Visible = False
    BottomAxis.Title.Caption = 'Time (s)'
    BottomAxis.Title.Font.Name = 'Times New Roman'
    DepthAxis.Axis.Width = 1
    DepthAxis.Grid.Color = clBlack
    DepthAxis.LabelsFormat.Font.Height = -13
    DepthAxis.LabelsFormat.Font.Name = 'Times New Roman'
    DepthAxis.MinorTicks.Visible = False
    DepthAxis.Ticks.Color = clBlack
    DepthAxis.TicksInner.Visible = False
    DepthAxis.Title.Font.Name = 'Times New Roman'
    DepthTopAxis.Axis.Width = 1
    DepthTopAxis.Grid.Color = clBlack
    DepthTopAxis.LabelsFormat.Font.Height = -13
    DepthTopAxis.LabelsFormat.Font.Name = 'Times New Roman'
    DepthTopAxis.MinorTicks.Visible = False
    DepthTopAxis.Ticks.Color = clBlack
    DepthTopAxis.TicksInner.Visible = False
    DepthTopAxis.Title.Font.Name = 'Times New Roman'
    LeftAxis.Axis.Width = 1
    LeftAxis.Grid.Color = clBlack
    LeftAxis.LabelsFormat.Font.Height = -13
    LeftAxis.LabelsFormat.Font.Name = 'Times New Roman'
    LeftAxis.MinorTicks.Visible = False
    LeftAxis.Ticks.Color = clBlack
    LeftAxis.TicksInner.Visible = False
    LeftAxis.Title.Caption = 'Amplitudo'
    LeftAxis.Title.Font.Name = 'Times New Roman'
    RightAxis.Axis.Width = 1
    RightAxis.Grid.Color = clBlack
    RightAxis.LabelsFormat.Font.Height = -13
    RightAxis.LabelsFormat.Font.Name = 'Times New Roman'
    RightAxis.MinorTicks.Visible = False
    RightAxis.Ticks.Color = clBlack
    RightAxis.TicksInner.Visible = False
    RightAxis.Title.Font.Name = 'Times New Roman'
    TopAxis.Axis.Width = 1
    TopAxis.Grid.Color = clBlack
    TopAxis.LabelsFormat.Font.Height = -13
    TopAxis.LabelsFormat.Font.Name = 'Times New Roman'
    TopAxis.MinorTicks.Visible = False
    TopAxis.Ticks.Color = clBlack
    TopAxis.TicksInner.Visible = False
    TopAxis.Title.Font.Name = 'Times New Roman'
    View3D = False
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 2
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = -2
    ColorPalette = (
      16711680
      65280
      16776960
      255
      16711935
      65535
      8388608
      32768
      8421376
      128
      8388736
      32896)
    object Series2: TLineSeries
      HoverElement = [heCurrent]
      Marks.Font.Height = -13
      Marks.Font.Name = 'Times New Roman'
      Marks.Transparent = True
      Marks.Arrow.Color = clBlack
      Marks.Callout.Arrow.Color = clBlack
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
  object Chart3: TChart
    Left = 159
    Top = 175
    Width = 578
    Height = 194
    BackWall.Color = clWhite
    BackWall.Dark3D = False
    BackWall.Size = 8
    BackWall.Transparent = False
    Border.Visible = True
    BottomWall.Dark3D = False
    BottomWall.Size = 8
    Foot.Font.Color = clBlue
    LeftWall.Color = clWhite
    LeftWall.Dark3D = False
    LeftWall.Size = 8
    Legend.Font.Height = -13
    Legend.Font.Name = 'Times New Roman'
    Legend.Frame.Visible = False
    Legend.Shadow.HorizSize = 0
    Legend.Shadow.Transparency = 0
    Legend.Shadow.VertSize = 0
    Legend.Symbol.Pen.Visible = False
    Legend.Transparent = True
    Legend.Visible = False
    RightWall.Color = clWhite
    RightWall.Dark3D = False
    RightWall.Size = 8
    Title.Font.Color = clBlack
    Title.Font.Height = -16
    Title.Font.Name = 'Times New Roman'
    Title.Text.Strings = (
      'BPF orde 8')
    BottomAxis.Axis.Width = 1
    BottomAxis.Grid.Color = clBlack
    BottomAxis.GridCentered = True
    BottomAxis.LabelsFormat.Font.Height = -13
    BottomAxis.LabelsFormat.Font.Name = 'Times New Roman'
    BottomAxis.MinorTicks.Visible = False
    BottomAxis.Ticks.Color = clBlack
    BottomAxis.TicksInner.Visible = False
    BottomAxis.Title.Caption = 'Time (s)'
    BottomAxis.Title.Font.Name = 'Times New Roman'
    DepthAxis.Axis.Width = 1
    DepthAxis.Grid.Color = clBlack
    DepthAxis.LabelsFormat.Font.Height = -13
    DepthAxis.LabelsFormat.Font.Name = 'Times New Roman'
    DepthAxis.MinorTicks.Visible = False
    DepthAxis.Ticks.Color = clBlack
    DepthAxis.TicksInner.Visible = False
    DepthAxis.Title.Font.Name = 'Times New Roman'
    DepthTopAxis.Axis.Width = 1
    DepthTopAxis.Grid.Color = clBlack
    DepthTopAxis.LabelsFormat.Font.Height = -13
    DepthTopAxis.LabelsFormat.Font.Name = 'Times New Roman'
    DepthTopAxis.MinorTicks.Visible = False
    DepthTopAxis.Ticks.Color = clBlack
    DepthTopAxis.TicksInner.Visible = False
    DepthTopAxis.Title.Font.Name = 'Times New Roman'
    LeftAxis.Axis.Width = 1
    LeftAxis.Grid.Color = clBlack
    LeftAxis.LabelsFormat.Font.Height = -13
    LeftAxis.LabelsFormat.Font.Name = 'Times New Roman'
    LeftAxis.MinorTicks.Visible = False
    LeftAxis.Ticks.Color = clBlack
    LeftAxis.TicksInner.Visible = False
    LeftAxis.Title.Caption = 'Amplitudo'
    LeftAxis.Title.Font.Name = 'Times New Roman'
    RightAxis.Axis.Width = 1
    RightAxis.Grid.Color = clBlack
    RightAxis.LabelsFormat.Font.Height = -13
    RightAxis.LabelsFormat.Font.Name = 'Times New Roman'
    RightAxis.MinorTicks.Visible = False
    RightAxis.Ticks.Color = clBlack
    RightAxis.TicksInner.Visible = False
    RightAxis.Title.Font.Name = 'Times New Roman'
    TopAxis.Axis.Width = 1
    TopAxis.Grid.Color = clBlack
    TopAxis.LabelsFormat.Font.Height = -13
    TopAxis.LabelsFormat.Font.Name = 'Times New Roman'
    TopAxis.MinorTicks.Visible = False
    TopAxis.Ticks.Color = clBlack
    TopAxis.TicksInner.Visible = False
    TopAxis.Title.Font.Name = 'Times New Roman'
    View3D = False
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 3
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = -2
    ColorPalette = (
      16711680
      65280
      16776960
      255
      16711935
      65535
      8388608
      32768
      8421376
      128
      8388736
      32896)
    object Series3: TLineSeries
      HoverElement = [heCurrent]
      Marks.Font.Height = -13
      Marks.Font.Name = 'Times New Roman'
      Marks.Transparent = True
      Marks.Arrow.Color = clBlack
      Marks.Callout.Arrow.Color = clBlack
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
  object Chart4: TChart
    Left = 743
    Top = 175
    Width = 554
    Height = 194
    BackWall.Color = clWhite
    BackWall.Dark3D = False
    BackWall.Size = 8
    BackWall.Transparent = False
    Border.Visible = True
    BottomWall.Dark3D = False
    BottomWall.Size = 8
    Foot.Font.Color = clBlue
    LeftWall.Color = clWhite
    LeftWall.Dark3D = False
    LeftWall.Size = 8
    Legend.Font.Height = -13
    Legend.Font.Name = 'Times New Roman'
    Legend.Frame.Visible = False
    Legend.Shadow.HorizSize = 0
    Legend.Shadow.Transparency = 0
    Legend.Shadow.VertSize = 0
    Legend.Symbol.Pen.Visible = False
    Legend.Transparent = True
    Legend.Visible = False
    RightWall.Color = clWhite
    RightWall.Dark3D = False
    RightWall.Size = 8
    Title.Font.Color = clBlack
    Title.Font.Height = -16
    Title.Font.Name = 'Times New Roman'
    Title.Text.Strings = (
      'Shannon Energy')
    BottomAxis.Axis.Width = 1
    BottomAxis.Grid.Color = clBlack
    BottomAxis.GridCentered = True
    BottomAxis.LabelsFormat.Font.Height = -13
    BottomAxis.LabelsFormat.Font.Name = 'Times New Roman'
    BottomAxis.MinorTicks.Visible = False
    BottomAxis.Ticks.Color = clBlack
    BottomAxis.TicksInner.Visible = False
    BottomAxis.Title.Caption = 'Time (s)'
    BottomAxis.Title.Font.Name = 'Times New Roman'
    DepthAxis.Axis.Width = 1
    DepthAxis.Grid.Color = clBlack
    DepthAxis.LabelsFormat.Font.Height = -13
    DepthAxis.LabelsFormat.Font.Name = 'Times New Roman'
    DepthAxis.MinorTicks.Visible = False
    DepthAxis.Ticks.Color = clBlack
    DepthAxis.TicksInner.Visible = False
    DepthAxis.Title.Font.Name = 'Times New Roman'
    DepthTopAxis.Axis.Width = 1
    DepthTopAxis.Grid.Color = clBlack
    DepthTopAxis.LabelsFormat.Font.Height = -13
    DepthTopAxis.LabelsFormat.Font.Name = 'Times New Roman'
    DepthTopAxis.MinorTicks.Visible = False
    DepthTopAxis.Ticks.Color = clBlack
    DepthTopAxis.TicksInner.Visible = False
    DepthTopAxis.Title.Font.Name = 'Times New Roman'
    LeftAxis.Axis.Width = 1
    LeftAxis.Grid.Color = clBlack
    LeftAxis.LabelsFormat.Font.Height = -13
    LeftAxis.LabelsFormat.Font.Name = 'Times New Roman'
    LeftAxis.MinorTicks.Visible = False
    LeftAxis.Ticks.Color = clBlack
    LeftAxis.TicksInner.Visible = False
    LeftAxis.Title.Caption = 'Amplitudo'
    LeftAxis.Title.Font.Name = 'Times New Roman'
    RightAxis.Axis.Width = 1
    RightAxis.Grid.Color = clBlack
    RightAxis.LabelsFormat.Font.Height = -13
    RightAxis.LabelsFormat.Font.Name = 'Times New Roman'
    RightAxis.MinorTicks.Visible = False
    RightAxis.Ticks.Color = clBlack
    RightAxis.TicksInner.Visible = False
    RightAxis.Title.Font.Name = 'Times New Roman'
    TopAxis.Axis.Width = 1
    TopAxis.Grid.Color = clBlack
    TopAxis.LabelsFormat.Font.Height = -13
    TopAxis.LabelsFormat.Font.Name = 'Times New Roman'
    TopAxis.MinorTicks.Visible = False
    TopAxis.Ticks.Color = clBlack
    TopAxis.TicksInner.Visible = False
    TopAxis.Title.Font.Name = 'Times New Roman'
    View3D = False
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 4
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = -2
    ColorPalette = (
      16711680
      65280
      16776960
      255
      16711935
      65535
      8388608
      32768
      8421376
      128
      8388736
      32896)
    object Series4: TLineSeries
      HoverElement = [heCurrent]
      Marks.Font.Height = -13
      Marks.Font.Name = 'Times New Roman'
      Marks.Transparent = True
      Marks.Arrow.Color = clBlack
      Marks.Callout.Arrow.Color = clBlack
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
  object ListBox1: TListBox
    Left = 8
    Top = 410
    Width = 153
    Height = 151
    ItemHeight = 13
    TabOrder = 5
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 323
    Width = 153
    Height = 81
    Caption = 'Feature Extraction'
    TabOrder = 6
    object Button4: TButton
      Left = 3
      Top = 16
      Width = 147
      Height = 62
      Caption = 'CWT'
      TabOrder = 0
      OnClick = Button4Click
    end
  end
  object Chart5: TChart
    Left = 743
    Top = 375
    Width = 554
    Height = 186
    BackWall.Color = clWhite
    BackWall.Dark3D = False
    BackWall.Size = 8
    BackWall.Transparent = False
    Border.Visible = True
    BottomWall.Dark3D = False
    BottomWall.Size = 8
    Foot.Font.Color = clBlue
    LeftWall.Color = clWhite
    LeftWall.Dark3D = False
    LeftWall.Size = 8
    Legend.Font.Height = -13
    Legend.Font.Name = 'Times New Roman'
    Legend.Frame.Visible = False
    Legend.Shadow.HorizSize = 0
    Legend.Shadow.Transparency = 0
    Legend.Shadow.VertSize = 0
    Legend.Symbol.Pen.Visible = False
    Legend.Transparent = True
    Legend.Visible = False
    RightWall.Color = clWhite
    RightWall.Dark3D = False
    RightWall.Size = 8
    Title.Font.Color = clBlack
    Title.Font.Height = -16
    Title.Font.Name = 'Times New Roman'
    Title.Text.Strings = (
      'Segmentasi (shanon energy)')
    BottomAxis.Axis.Width = 1
    BottomAxis.Grid.Color = clBlack
    BottomAxis.GridCentered = True
    BottomAxis.LabelsFormat.Font.Height = -13
    BottomAxis.LabelsFormat.Font.Name = 'Times New Roman'
    BottomAxis.MinorTicks.Visible = False
    BottomAxis.Ticks.Color = clBlack
    BottomAxis.TicksInner.Visible = False
    BottomAxis.Title.Caption = 'Samples '
    BottomAxis.Title.Font.Name = 'Times New Roman'
    DepthAxis.Axis.Width = 1
    DepthAxis.Grid.Color = clBlack
    DepthAxis.LabelsFormat.Font.Height = -13
    DepthAxis.LabelsFormat.Font.Name = 'Times New Roman'
    DepthAxis.MinorTicks.Visible = False
    DepthAxis.Ticks.Color = clBlack
    DepthAxis.TicksInner.Visible = False
    DepthAxis.Title.Font.Name = 'Times New Roman'
    DepthTopAxis.Axis.Width = 1
    DepthTopAxis.Grid.Color = clBlack
    DepthTopAxis.LabelsFormat.Font.Height = -13
    DepthTopAxis.LabelsFormat.Font.Name = 'Times New Roman'
    DepthTopAxis.MinorTicks.Visible = False
    DepthTopAxis.Ticks.Color = clBlack
    DepthTopAxis.TicksInner.Visible = False
    DepthTopAxis.Title.Font.Name = 'Times New Roman'
    LeftAxis.Axis.Width = 1
    LeftAxis.Grid.Color = clBlack
    LeftAxis.LabelsFormat.Font.Height = -13
    LeftAxis.LabelsFormat.Font.Name = 'Times New Roman'
    LeftAxis.MinorTicks.Visible = False
    LeftAxis.Ticks.Color = clBlack
    LeftAxis.TicksInner.Visible = False
    LeftAxis.Title.Caption = 'Amplitudo'
    LeftAxis.Title.Font.Name = 'Times New Roman'
    RightAxis.Axis.Width = 1
    RightAxis.Grid.Color = clBlack
    RightAxis.LabelsFormat.Font.Height = -13
    RightAxis.LabelsFormat.Font.Name = 'Times New Roman'
    RightAxis.MinorTicks.Visible = False
    RightAxis.Ticks.Color = clBlack
    RightAxis.TicksInner.Visible = False
    RightAxis.Title.Font.Name = 'Times New Roman'
    TopAxis.Axis.Width = 1
    TopAxis.Grid.Color = clBlack
    TopAxis.LabelsFormat.Font.Height = -13
    TopAxis.LabelsFormat.Font.Name = 'Times New Roman'
    TopAxis.MinorTicks.Visible = False
    TopAxis.Ticks.Color = clBlack
    TopAxis.TicksInner.Visible = False
    TopAxis.Title.Font.Name = 'Times New Roman'
    View3D = False
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 7
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = -2
    ColorPalette = (
      16711680
      65280
      16776960
      255
      16711935
      65535
      8388608
      32768
      8421376
      128
      8388736
      32896)
    object Series5: TLineSeries
      HoverElement = [heCurrent]
      Marks.Font.Height = -13
      Marks.Font.Name = 'Times New Roman'
      Marks.Transparent = True
      Marks.Arrow.Color = clBlack
      Marks.Callout.Arrow.Color = clBlack
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
end
