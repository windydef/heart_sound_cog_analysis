object Form5: TForm5
  Left = 0
  Top = 0
  Caption = 'CWT and COG'
  ClientHeight = 580
  ClientWidth = 1306
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesigned
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 8
    Top = 3
    Width = 1305
    Height = 577
    ActivePage = TabSheet2
    TabOrder = 0
    object TabSheet2: TTabSheet
      Caption = 'Heart Sound Analysis'
      ImageIndex = 1
      object Image4: TImage
        Left = 247
        Top = 223
        Width = 400
        Height = 300
      end
      object Image5: TImage
        Left = 191
        Top = 223
        Width = 50
        Height = 255
      end
      object Label5: TLabel
        Left = 191
        Top = 492
        Width = 31
        Height = 13
        Caption = 'Max ='
      end
      object Label6: TLabel
        Left = 191
        Top = 522
        Width = 30
        Height = 13
        Caption = 'Min = '
      end
      object Image6: TImage
        Left = 653
        Top = 223
        Width = 400
        Height = 300
      end
      object GroupBox2: TGroupBox
        Left = 0
        Top = 0
        Width = 185
        Height = 153
        Caption = 'CWT Properties'
        TabOrder = 0
        object Label3: TLabel
          Left = 16
          Top = 27
          Width = 25
          Height = 13
          Caption = 'Scale'
        end
        object Label4: TLabel
          Left = 16
          Top = 51
          Width = 25
          Height = 13
          Caption = 'Delta'
        end
        object Edit3: TEdit
          Left = 75
          Top = 24
          Width = 107
          Height = 21
          TabOrder = 0
          Text = '0,001'
        end
        object Edit4: TEdit
          Left = 75
          Top = 51
          Width = 107
          Height = 21
          TabOrder = 1
          Text = '0,001'
        end
        object Button3: TButton
          Left = 16
          Top = 78
          Width = 166
          Height = 67
          Caption = 'CWT'
          TabOrder = 2
          OnClick = Button3Click
        end
      end
      object ListBox1: TListBox
        Left = 807
        Top = 3
        Width = 162
        Height = 214
        ItemHeight = 13
        TabOrder = 1
      end
      object ListBox2: TListBox
        Left = 975
        Top = 3
        Width = 306
        Height = 214
        ItemHeight = 13
        TabOrder = 2
      end
      object GroupBox3: TGroupBox
        Left = 0
        Top = 159
        Width = 185
        Height = 79
        Caption = 'Thresholding'
        TabOrder = 3
        object Label7: TLabel
          Left = 16
          Top = 24
          Width = 47
          Height = 13
          Caption = 'Threshold'
        end
        object Edit5: TEdit
          Left = 69
          Top = 24
          Width = 78
          Height = 21
          TabOrder = 0
        end
        object ScrollBar1: TScrollBar
          Left = 16
          Top = 51
          Width = 153
          Height = 17
          Max = 2000000
          PageSize = 0
          Position = 549019
          TabOrder = 1
          OnChange = ScrollBar1Change
        end
      end
      object ProgressBar1: TProgressBar
        Left = 191
        Top = 188
        Width = 610
        Height = 29
        TabOrder = 4
      end
      object ListBox3: TListBox
        Left = 1059
        Top = 223
        Width = 222
        Height = 300
        ItemHeight = 13
        TabOrder = 5
      end
      object Chart2: TChart
        Left = 191
        Top = -1
        Width = 610
        Height = 183
        BackWall.Brush.Gradient.Direction = gdBottomTop
        BackWall.Brush.Gradient.EndColor = clWhite
        BackWall.Brush.Gradient.StartColor = 15395562
        BackWall.Brush.Gradient.Visible = True
        BackWall.Transparent = False
        Foot.Font.Color = clBlue
        Foot.Font.Name = 'Verdana'
        Gradient.Direction = gdBottomTop
        Gradient.EndColor = clWhite
        Gradient.MidColor = 15395562
        Gradient.StartColor = 15395562
        Gradient.Visible = True
        LeftWall.Color = 14745599
        Legend.Font.Name = 'Verdana'
        Legend.Shadow.Transparency = 0
        Legend.Visible = False
        RightWall.Color = 14745599
        Title.Font.Name = 'Verdana'
        Title.Text.Strings = (
          'Segmented Signal')
        BottomAxis.Axis.Color = 4210752
        BottomAxis.Grid.Color = 11119017
        BottomAxis.LabelsFormat.Font.Name = 'Verdana'
        BottomAxis.TicksInner.Color = 11119017
        BottomAxis.Title.Caption = 'Time (s)'
        BottomAxis.Title.Font.Name = 'Verdana'
        DepthAxis.Axis.Color = 4210752
        DepthAxis.Grid.Color = 11119017
        DepthAxis.LabelsFormat.Font.Name = 'Verdana'
        DepthAxis.TicksInner.Color = 11119017
        DepthAxis.Title.Font.Name = 'Verdana'
        DepthTopAxis.Axis.Color = 4210752
        DepthTopAxis.Grid.Color = 11119017
        DepthTopAxis.LabelsFormat.Font.Name = 'Verdana'
        DepthTopAxis.TicksInner.Color = 11119017
        DepthTopAxis.Title.Font.Name = 'Verdana'
        LeftAxis.Axis.Color = 4210752
        LeftAxis.Grid.Color = 11119017
        LeftAxis.LabelsFormat.Font.Name = 'Verdana'
        LeftAxis.TicksInner.Color = 11119017
        LeftAxis.Title.Caption = 'Amplitude'
        LeftAxis.Title.Font.Name = 'Verdana'
        RightAxis.Axis.Color = 4210752
        RightAxis.Grid.Color = 11119017
        RightAxis.LabelsFormat.Font.Name = 'Verdana'
        RightAxis.TicksInner.Color = 11119017
        RightAxis.Title.Font.Name = 'Verdana'
        TopAxis.Axis.Color = 4210752
        TopAxis.Grid.Color = 11119017
        TopAxis.LabelsFormat.Font.Name = 'Verdana'
        TopAxis.TicksInner.Color = 11119017
        TopAxis.Title.Font.Name = 'Verdana'
        View3D = False
        TabOrder = 6
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series2: TLineSeries
          HoverElement = [heCurrent]
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object GroupBox8: TGroupBox
        Left = 0
        Top = 244
        Width = 185
        Height = 181
        Caption = 'COG'
        TabOrder = 7
        object Label22: TLabel
          Left = 11
          Top = 60
          Width = 32
          Height = 13
          Caption = 'Count '
        end
        object Label23: TLabel
          Left = 11
          Top = 88
          Width = 77
          Height = 13
          Caption = 'Interval COG = '
        end
        object Button5: TButton
          Left = 6
          Top = 107
          Width = 176
          Height = 62
          Caption = 'Detect'
          TabOrder = 0
          OnClick = Button5Click
        end
        object SpinEdit1: TSpinEdit
          Left = 91
          Top = 59
          Width = 38
          Height = 22
          MaxValue = 0
          MinValue = 0
          TabOrder = 1
          Value = 0
        end
        object Button1: TButton
          Left = 11
          Top = 27
          Width = 171
          Height = 26
          Caption = 'Compute'
          TabOrder = 2
          OnClick = Button4Click
        end
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Properties COG'
      ImageIndex = 2
      object Image3: TImage
        Left = 3
        Top = 311
        Width = 46
        Height = 133
      end
      object Chart3: TChart
        Left = 0
        Top = 3
        Width = 449
        Height = 302
        BackWall.Brush.Gradient.Direction = gdBottomTop
        BackWall.Brush.Gradient.EndColor = clWhite
        BackWall.Brush.Gradient.StartColor = 15395562
        BackWall.Brush.Gradient.Visible = True
        BackWall.Transparent = False
        Foot.Font.Color = clBlue
        Foot.Font.Name = 'Verdana'
        Gradient.Direction = gdBottomTop
        Gradient.EndColor = clWhite
        Gradient.MidColor = 15395562
        Gradient.StartColor = 15395562
        Gradient.Visible = True
        LeftWall.Color = 14745599
        Legend.Font.Name = 'Verdana'
        Legend.Shadow.Transparency = 0
        RightWall.Color = 14745599
        Title.Font.Name = 'Verdana'
        Title.Text.Strings = (
          'CWT')
        BottomAxis.Axis.Color = 4210752
        BottomAxis.Grid.Color = 11119017
        BottomAxis.LabelsFormat.Font.Name = 'Verdana'
        BottomAxis.TicksInner.Color = 11119017
        BottomAxis.Title.Font.Name = 'Verdana'
        Chart3DPercent = 1
        DepthAxis.Axis.Color = 4210752
        DepthAxis.Grid.Color = 11119017
        DepthAxis.LabelsFormat.Font.Name = 'Verdana'
        DepthAxis.TicksInner.Color = 11119017
        DepthAxis.Title.Font.Name = 'Verdana'
        DepthTopAxis.Axis.Color = 4210752
        DepthTopAxis.Grid.Color = 11119017
        DepthTopAxis.LabelsFormat.Font.Name = 'Verdana'
        DepthTopAxis.TicksInner.Color = 11119017
        DepthTopAxis.Title.Font.Name = 'Verdana'
        LeftAxis.Axis.Color = 4210752
        LeftAxis.Grid.Color = 11119017
        LeftAxis.LabelsFormat.Font.Name = 'Verdana'
        LeftAxis.TicksInner.Color = 11119017
        LeftAxis.Title.Font.Name = 'Verdana'
        RightAxis.Axis.Color = 4210752
        RightAxis.Grid.Color = 11119017
        RightAxis.LabelsFormat.Font.Name = 'Verdana'
        RightAxis.TicksInner.Color = 11119017
        RightAxis.Title.Font.Name = 'Verdana'
        TopAxis.Axis.Color = 4210752
        TopAxis.Grid.Color = 11119017
        TopAxis.LabelsFormat.Font.Name = 'Verdana'
        TopAxis.TicksInner.Color = 11119017
        TopAxis.Title.Font.Name = 'Verdana'
        TabOrder = 0
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series3: TColorGridSeries
          HoverElement = []
          Active = False
          Marks.Callout.Length = 0
          NumXValues = 100
          NumZValues = 100
          Pen.Visible = False
          PaletteStyle = psRainbow
          UseColorRange = False
          UsePalette = True
          XValues.Name = 'X'
          XValues.Order = loNone
          YValues.Name = 'Y'
          YValues.Order = loNone
          ZValues.Name = 'Z'
          ZValues.Order = loNone
        end
        object Series4: TColorGridSeries
          HoverElement = []
          CenteredPoints = True
          Marks.Callout.Length = 0
          NumXValues = 100
          NumZValues = 100
          Pen.Visible = False
          PaletteStyle = psRainbow
          UseColorRange = False
          UsePalette = True
          XValues.Name = 'X'
          XValues.Order = loNone
          YValues.Name = 'Y'
          YValues.Order = loNone
          ZValues.Name = 'Z'
          ZValues.Order = loNone
        end
      end
      object Chart4: TChart
        Left = 455
        Top = 3
        Width = 434
        Height = 302
        BackWall.Brush.Gradient.Direction = gdBottomTop
        BackWall.Brush.Gradient.EndColor = clWhite
        BackWall.Brush.Gradient.StartColor = 15395562
        BackWall.Brush.Gradient.Visible = True
        BackWall.Transparent = False
        Foot.Font.Color = clBlue
        Foot.Font.Name = 'Verdana'
        Gradient.Direction = gdBottomTop
        Gradient.EndColor = clWhite
        Gradient.MidColor = 15395562
        Gradient.StartColor = 15395562
        Gradient.Visible = True
        LeftWall.Color = 14745599
        Legend.Font.Name = 'Verdana'
        Legend.Shadow.Transparency = 0
        RightWall.Color = 14745599
        Title.Font.Name = 'Verdana'
        Title.Text.Strings = (
          'Thresholding')
        BottomAxis.Axis.Color = 4210752
        BottomAxis.Grid.Color = 11119017
        BottomAxis.LabelsFormat.Font.Name = 'Verdana'
        BottomAxis.TicksInner.Color = 11119017
        BottomAxis.Title.Font.Name = 'Verdana'
        Chart3DPercent = 1
        DepthAxis.Axis.Color = 4210752
        DepthAxis.Grid.Color = 11119017
        DepthAxis.LabelsFormat.Font.Name = 'Verdana'
        DepthAxis.TicksInner.Color = 11119017
        DepthAxis.Title.Font.Name = 'Verdana'
        DepthTopAxis.Axis.Color = 4210752
        DepthTopAxis.Grid.Color = 11119017
        DepthTopAxis.LabelsFormat.Font.Name = 'Verdana'
        DepthTopAxis.TicksInner.Color = 11119017
        DepthTopAxis.Title.Font.Name = 'Verdana'
        LeftAxis.Axis.Color = 4210752
        LeftAxis.Grid.Color = 11119017
        LeftAxis.LabelsFormat.Font.Name = 'Verdana'
        LeftAxis.TicksInner.Color = 11119017
        LeftAxis.Title.Font.Name = 'Verdana'
        RightAxis.Axis.Color = 4210752
        RightAxis.Grid.Color = 11119017
        RightAxis.LabelsFormat.Font.Name = 'Verdana'
        RightAxis.TicksInner.Color = 11119017
        RightAxis.Title.Font.Name = 'Verdana'
        TopAxis.Axis.Color = 4210752
        TopAxis.Grid.Color = 11119017
        TopAxis.LabelsFormat.Font.Name = 'Verdana'
        TopAxis.TicksInner.Color = 11119017
        TopAxis.Title.Font.Name = 'Verdana'
        TabOrder = 1
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series5: TColorGridSeries
          HoverElement = []
          Marks.Callout.Length = 0
          NumXValues = 100
          NumZValues = 100
          Pen.Width = 0
          Pen.Visible = False
          PaletteStyle = psRainbow
          UseColorRange = False
          UsePalette = True
          XValues.Name = 'X'
          XValues.Order = loNone
          YValues.Name = 'Y'
          YValues.Order = loNone
          ZValues.Name = 'Z'
          ZValues.Order = loNone
        end
      end
      object GroupBox5: TGroupBox
        Left = 55
        Top = 311
        Width = 178
        Height = 139
        Caption = 'Daerah 1'
        TabOrder = 2
        object Label8: TLabel
          Left = 24
          Top = 29
          Width = 32
          Height = 13
          Caption = 'a Awal'
        end
        object Label10: TLabel
          Left = 23
          Top = 48
          Width = 33
          Height = 13
          Caption = 'a Akhir'
        end
        object Label11: TLabel
          Left = 26
          Top = 75
          Width = 30
          Height = 13
          Caption = 't Awal'
        end
        object Label12: TLabel
          Left = 25
          Top = 104
          Width = 31
          Height = 13
          Caption = 't Akhir'
        end
        object Edit6: TEdit
          Left = 62
          Top = 21
          Width = 73
          Height = 21
          TabOrder = 0
          Text = '42'
        end
        object Edit7: TEdit
          Left = 62
          Top = 48
          Width = 73
          Height = 21
          TabOrder = 1
          Text = '96'
        end
        object Edit8: TEdit
          Left = 62
          Top = 75
          Width = 73
          Height = 21
          TabOrder = 2
          Text = '25'
        end
        object Edit9: TEdit
          Left = 62
          Top = 102
          Width = 73
          Height = 21
          TabOrder = 3
          Text = '53'
        end
      end
      object GroupBox6: TGroupBox
        Left = 239
        Top = 311
        Width = 179
        Height = 138
        Caption = 'Daerah 2'
        TabOrder = 3
        object Label9: TLabel
          Left = 19
          Top = 24
          Width = 33
          Height = 13
          Caption = 'A Awal'
        end
        object Label13: TLabel
          Left = 19
          Top = 56
          Width = 33
          Height = 13
          Caption = 'a Akhir'
        end
        object Label14: TLabel
          Left = 18
          Top = 83
          Width = 30
          Height = 13
          Caption = 't Awal'
        end
        object Label15: TLabel
          Left = 19
          Top = 112
          Width = 31
          Height = 13
          Caption = 't Akhir'
        end
        object Edit10: TEdit
          Left = 80
          Top = 24
          Width = 78
          Height = 21
          TabOrder = 0
          Text = '12'
        end
        object Edit11: TEdit
          Left = 80
          Top = 51
          Width = 78
          Height = 21
          TabOrder = 1
          Text = '41'
        end
        object Edit12: TEdit
          Left = 80
          Top = 78
          Width = 78
          Height = 21
          TabOrder = 2
          Text = '21'
        end
        object Edit13: TEdit
          Left = 80
          Top = 105
          Width = 78
          Height = 21
          TabOrder = 3
          Text = '40'
        end
      end
      object GroupBox7: TGroupBox
        Left = 424
        Top = 311
        Width = 178
        Height = 139
        Caption = 'Daerah 3'
        TabOrder = 4
        object Label16: TLabel
          Left = 19
          Top = 16
          Width = 33
          Height = 13
          Caption = 'A Awal'
        end
        object Label17: TLabel
          Left = 19
          Top = 48
          Width = 33
          Height = 13
          Caption = 'a Akhir'
        end
        object Label18: TLabel
          Left = 18
          Top = 75
          Width = 30
          Height = 13
          Caption = 't Awal'
        end
        object Label19: TLabel
          Left = 19
          Top = 104
          Width = 31
          Height = 13
          Caption = 't Akhir'
        end
        object Edit14: TEdit
          Left = 80
          Top = 16
          Width = 75
          Height = 21
          TabOrder = 0
          Text = '10'
        end
        object Edit15: TEdit
          Left = 80
          Top = 43
          Width = 75
          Height = 21
          TabOrder = 1
          Text = '16'
        end
        object Edit16: TEdit
          Left = 80
          Top = 70
          Width = 75
          Height = 21
          TabOrder = 2
          Text = '71'
        end
        object Edit17: TEdit
          Left = 80
          Top = 97
          Width = 75
          Height = 21
          TabOrder = 3
          Text = '74'
        end
      end
      object GroupBox4: TGroupBox
        Left = 608
        Top = 311
        Width = 185
        Height = 87
        Caption = 'COG'
        TabOrder = 5
        object RadioButton1: TRadioButton
          Left = 16
          Top = 16
          Width = 113
          Height = 17
          Caption = 'Detect 1'
          TabOrder = 0
        end
        object RadioButton2: TRadioButton
          Left = 16
          Top = 39
          Width = 113
          Height = 17
          Caption = 'Detect 2'
          TabOrder = 1
        end
        object RadioButton3: TRadioButton
          Left = 16
          Top = 62
          Width = 113
          Height = 17
          Caption = 'Detect 3'
          Checked = True
          TabOrder = 2
          TabStop = True
        end
      end
    end
  end
end
