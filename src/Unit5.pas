unit Unit5;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls,
  VclTee.TeeGDIPlus, VCLTee.TeEngine, Vcl.ExtCtrls, VCLTee.TeeProcs,
  VCLTee.Chart, VCLTee.Series,math, VCLTee.TeeSurfa, Vcl.Samples.Spin;

type
  TForm5 = class(TForm)
    PageControl1: TPageControl;
    TabSheet2: TTabSheet;
    GroupBox2: TGroupBox;
    Edit3: TEdit;
    Edit4: TEdit;
    Label3: TLabel;
    Label4: TLabel;
    Button3: TButton;
    Image4: TImage;
    Image5: TImage;
    Label5: TLabel;
    Label6: TLabel;
    Image6: TImage;
    ListBox1: TListBox;
    ListBox2: TListBox;
    GroupBox3: TGroupBox;
    ProgressBar1: TProgressBar;
    Label7: TLabel;
    Edit5: TEdit;
    ScrollBar1: TScrollBar;
    TabSheet3: TTabSheet;
    Chart3: TChart;
    Series3: TColorGridSeries;
    Series4: TColorGridSeries;
    Chart4: TChart;
    Series5: TColorGridSeries;
    GroupBox5: TGroupBox;
    Label8: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Edit9: TEdit;
    GroupBox6: TGroupBox;
    Label9: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Edit10: TEdit;
    Edit11: TEdit;
    Edit12: TEdit;
    Edit13: TEdit;
    GroupBox7: TGroupBox;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Edit14: TEdit;
    Edit15: TEdit;
    Edit16: TEdit;
    Edit17: TEdit;
    ListBox3: TListBox;
    Chart2: TChart;
    Series2: TLineSeries;
    GroupBox8: TGroupBox;
    Label22: TLabel;
    Label23: TLabel;
    Button5: TButton;
    SpinEdit1: TSpinEdit;
    Image3: TImage;
    GroupBox4: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    Button1: TButton;
     procedure rumuscwt(var hitung : array of double;ndat : integer);
    procedure delay(lama:longint);
    procedure displaycwt;
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure threshold;
    procedure ScrollBar1Change(Sender: TObject);
    procedure cog(var b1,b2,b3,b4:Integer);
    procedure cogreal;
    procedure Button5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
 TYPE
    TRGBTripleArray = ARRAY[WORD] OF TRGBTriple;
    pRGBTripleArray = ^TRGBTripleArray;

var
  Form5: TForm5;
  n,i,j:integer;
  fs,timex1,timex2,cog_value,scaley1,scaley2,cog_z,cog_time1,cog_scale1,frekuensicog:double;
  re_mother,im_mother,x1,mother,time:array[0..2000] of double;
  cwtree,cwtimm,cwtt,cwt1,cwtth:array[0..100,0..100] of double;
  mag,point_k,point_z: array [0..10000] of real;
  jumlahdata,num_pick2: integer;
  xx1,xx2,yy1,yy2 : integer;
//cwt cog
  bskala,segawal,segakhir,th,sawal,sakhir,tawal,takhir,sawal2,sakhir2,tawal2,takhir2,sawal3,sakhir3,tawal3,takhir3: integer;
  askala,delta,dt,db,tau,wavril,wavimag,w0,b,t,sig1,sig2,sbx,sby: Real;
  cwtasli,cwtril,cwtimag,cwtp1,cwtp2: array[0..6000,0..6000] of extended;
  tht,thtt,tlt,tltt,shs,shss,sls,slss,dattot: Integer;
  dur: Extended;



  //----- Variable Spectral -----//
  Bitmap  : TBitmap;
  scala_y,scala_x:integer;
  lbl_skala, lbl_time : array [0..20] of DOUBLE;
  Row        :  pRGBTripleArray;
  value      :  BYTE;

implementation

{$R *.dfm}
uses
unit2,unit3,unit4,SpectraLibrary,   // RainbowColor
GraphicsMathLibrary,        //TMatrix
GraphicsPrimitivesLibrary;


  procedure TForm5.ScrollBar1Change(Sender: TObject);
begin
image6.Canvas.FloodFill(1,1,clblack,fsborder);
scrollbar1.max:=2000000;
th:=scrollbar1.Position;
edit5.Text:=floattostr(th);
threshold;
end;

procedure TForm5.rumuscwt(var hitung : array of double;ndat : integer);
var
  i,j,k,rowcount,columncount,n,f,e:integer;
  a_awal,dt,db,tx:extended;
  fk,tk:array [0..25000]of double;
begin
  dt:=1/form2.fs;
  rowcount:=100;
  columncount:=100;
  ai:= strtofloat (edit3.text);
  a_awal:=ai;
  da:= strtofloat (edit4.text);
  w0:=2*pi*0.849;//frekuensi resonan
  dattemp:=ndat;
  delay(1);
  for i:= 0 to Rowcount-1  do
  begin
    for j:= 0 to columncount-1 do
    begin
      Cwtre[j,i]:=0;
      Cwtim[j,i]:=0;
      Cwt[j,i]:=0;
    end;
  end;
  progressbar1.Max:=rowcount;
  progressbar1.Position:=0;
  db:=(ndat)*dt/(columncount-1);
  for i:= 0 to rowcount-1  do    //scale
  begin
    b:=0.0;
    temp1:=1/sqrt(ai)*1/power(pi,0.25);
    for j:= 0 to columncount-1 do    //translation
    begin
      t:=0.0;
      for k:= 1 to ndat do    //integration
      begin
        rem:=1/sqrt(ai)*1/power(pi,0.25)*Exp(-(t-b)/ai*(t-b)/ai/2.0)*cos(w0*(t-b)/ai);
        imm:=1/sqrt(ai)*-1/power(pi,0.25)*Exp(-(t-b)/ai*(t-b)/ai/2.0)*sin(w0*(t-b)/ai);
        cwtre[j,i]:=cwtre[j,i]+hitung[k]*rem;
        cwtim[j,i]:=cwtim[j,i]+hitung[k]*imm;
        t:=t+dt;
      end;
      //series2.AddXY(j,imm);
      cwt[j,i]:=sqrt(sqr(cwtre[j,i])+sqr(cwtim[j,i]));
      b:=b+db;
    end;
    ai:=ai+da;
    progressbar1.Position:=i;
  end;
   listbox1.Items.Add('CWT ');
for j:= 0 to RowCount-1  do      //skala
begin
  for i:= 0 to ColumnCount-1 do    //geser
  begin
    ListBox1.Items.Add('skala '+inttostr(j)+' cwt['+inttostr(i)+','+inttostr(j)+']='+floattostr(cwt[i,j])); //nilai cwt
   series4.AddXYZ(j,cwt[j,i],i);
  end;
end;
    fk[i] := (0.849)/(a_awal+i*da);

// Cari nilai min max CWT

    xMin := cwt[1,1];
    xMax := cwt[1,1];
    FOR j := 1 TO RowCount DO
    BEGIN
      FOR i := 1 TO ColumnCount DO
      BEGIN
        IF   cwt[i,j] < xMin
        THEN xMin := cwt[i,j]
        ELSE
          IF   cwt[i,j] > xMax
          THEN xMax := cwt[i,j]
      END;

    END;

     Bitmap := TBitmap.Create;
    TRY
      Bitmap.Width  := ColumnCount;
      Bitmap.Height := RowCount;
      Bitmap.PixelFormat := pf24bit;

       // rainbow colors
         FOR j := 1 TO RowCount-1 DO
        BEGIN
          row := Bitmap.Scanline[j];
          FOR i := 1 TO ColumnCount-1 DO
          BEGIN
            RainbowColor((cwt[i,j] - xMin)/(xMax - xMin),
                         Row[i].rgbtRed,
                         Row[i].rgbtGreen,
                         Row[i].rgbtBlue)
          END;
        END;

      Image4.Width  := 4*ColumnCount;
      Image4.Height := 3*RowCount;
      image4.Stretch := TRUE;
      Image4.Picture.Graphic := Bitmap;

    FINALLY
      Bitmap.Free
    END;



    // Show color scale   COLOR
    Bitmap := TBitmap.Create;
    TRY
      Bitmap.Width  := Image3.Width;
      Bitmap.Height := Image3.Height;
      Bitmap.PixelFormat := pf24bit;

      // Don't bother trying to optimize this since only needed once
      FOR j := 0 to  Bitmap.Height-1   DO
      BEGIN

        Row := Bitmap.ScanLine[j];

        FOR i :=  0 to  Bitmap.Width-1  DO
        BEGIN
       RainbowColor((bitmap.Height-j)/(Bitmap.height-1),
                           Row[i].rgbtRed,
                           Row[i].rgbtGreen,
                           Row[i].rgbtBlue)
        END
      END;

     Image5.Picture.Graphic := Bitmap

    FINALLY
      Bitmap.Free
    END;


showmessage ('Completed!');
  end;

procedure TForm5.Button3Click(Sender: TObject);
begin
series4.Clear;
rumuscwt(form2.Sinyalpotong,form2.lebar);
Label6.Caption:='Min : '+FloatToStr(Round(xMin*100)/100);
Label5.Caption:='Max : '+FloatToStr(Round(xMax*100)/100);
end;

procedure TForm5.Button4Click(Sender: TObject);
var normtlt,normtht: double;
begin
  if radiobutton1.Checked=True then
  begin
    sawal:=StrToInt(Edit6.Text);
    sakhir:=StrToInt(Edit7.Text);
    tawal:=StrToInt(Edit8.Text);
    takhir:=StrToInt(Edit9.Text);
    cog(sawal,sakhir,tawal,takhir);
    ListBox2.Items.Add('(1)');
    ListBox2.Items.Add('skala awal = '+IntToStr(sls));
    ListBox2.Items.Add('skala akhir = '+IntToStr(shs));
    ListBox2.Items.Add('reg. skala = '+IntToStr(shs-sls));
    normtlt:=(((form2.lebar)*tlt/100)+ form2.awal)/form2.fs;
    normtht:=(((form2.lebar)*tht/100)+form2.awal)/form2.fs;
    ListBox2.Items.Add('waktu awal = '+floatToStr(normtlt));
    ListBox2.Items.Add('waktu akhir = '+floatToStr(normtht));
    dur:=(normtht-normtlt);
    ListBox2.Items.Add('durasi = '+FloatToStr(dur)+' s');
    ListBox2.Items.Add('titik COG = ('+FloatToStr(sbx)+' , '+FloatToStr(sby)+')');
    ListBox2.Items.Add('----------------');
  end
  else if radiobutton2.Checked=true then
  begin
    sawal:=StrToInt(Edit6.Text);
    sakhir:=StrToInt(Edit7.Text);
    tawal:=StrToInt(Edit8.Text);
    takhir:=StrToInt(Edit9.Text);
    cog(sawal,sakhir,tawal,takhir);
    ListBox2.Items.Add('(1)');
    ListBox2.Items.Add('skala awal = '+IntToStr(sls));
    ListBox2.Items.Add('skala akhir = '+IntToStr(shs));
    ListBox2.Items.Add('reg. skala = '+IntToStr(shs-sls));
    normtlt:=(((form2.lebar)*tlt/100)+form2.awal)/form2.fs;
    normtht:=(((form2.lebar)*tht/100)+form2.awal)/form2.fs;
    ListBox2.Items.Add('waktu awal = '+floatToStr(normtlt));
    ListBox2.Items.Add('waktu akhir = '+floatToStr(normtht));
    dur:=(normtht-normtlt);
    ListBox2.Items.Add('durasi = '+FloatToStr(dur)+' s');
    ListBox2.Items.Add('titik COG = ('+FloatToStr(sbx)+' , '+FloatToStr(sby)+')');

    sawal2:=StrToInt(Edit10.Text);
    sakhir2:=StrToInt(Edit11.Text);
    tawal2:=StrToInt(Edit12.Text);
    takhir2:=StrToInt(Edit13.Text);
    cog(sawal2,sakhir2,tawal2,takhir2);
    ListBox2.Items.Add('(2)');
    ListBox2.Items.Add('skala awal = '+IntToStr(sls));
    ListBox2.Items.Add('skala akhir = '+IntToStr(shs));
    ListBox2.Items.Add('reg. skala = '+IntToStr(shs-sls));
    normtlt:=(((form2.lebar)*tlt/100)+form2.awal)/form2.fs;
    normtht:=(((form2.lebar)*tht/100)+form2.awal)/form2.fs;
    ListBox2.Items.Add('waktu awal = '+floatToStr(normtlt));
    ListBox2.Items.Add('waktu akhir = '+floatToStr(normtht));
    dur:=(normtht-normtlt);
    ListBox2.Items.Add('durasi = '+FloatToStr(dur)+' s');
    ListBox2.Items.Add('titik COG = ('+FloatToStr(sbx)+' , '+FloatToStr(sby)+')');
    ListBox2.Items.Add('----------------');
  end
  else if radiobutton3.Checked=True then
  begin
    sawal:=StrToInt(Edit6.Text);
    sakhir:=StrToInt(Edit7.Text);
    tawal:=StrToInt(Edit8.Text);
    takhir:=StrToInt(Edit9.Text);
    cog(sawal,sakhir,tawal,takhir);
    ListBox2.Items.Add('(1)');
    ListBox2.Items.Add('skala awal = '+IntToStr(sls));
    ListBox2.Items.Add('skala akhir = '+IntToStr(shs));
    ListBox2.Items.Add('reg. skala = '+IntToStr(shs-sls));
    normtlt:=(((form2.lebar)*tlt/100)+form2.awal)/form2.fs;
    normtht:=(((form2.lebar)*tht/100)+form2.awal)/form2.fs;
    ListBox2.Items.Add('waktu awal = '+floatToStr(normtlt));
    ListBox2.Items.Add('waktu akhir = '+floatToStr(normtht));
    dur:=(normtht-normtlt);
    ListBox2.Items.Add('durasi = '+FloatToStr(dur)+' s');
    ListBox2.Items.Add('titik COG = ('+FloatToStr(sbx)+' , '+FloatToStr(sby)+')');

    sawal2:=StrToInt(Edit10.Text);
    sakhir2:=StrToInt(Edit11.Text);
    tawal2:=StrToInt(Edit12.Text);
    takhir2:=StrToInt(Edit13.Text);
    cog(sawal2,sakhir2,tawal2,takhir2);
    ListBox2.Items.Add('(2)');
    ListBox2.Items.Add('skala awal = '+IntToStr(sls));
    ListBox2.Items.Add('skala akhir = '+IntToStr(shs));
    ListBox2.Items.Add('reg. skala = '+IntToStr(shs-sls));
    normtlt:=(((form2.lebar)*tlt/100)+form2.awal)/form2.fs;
    normtht:=(((form2.lebar)*tht/100)+form2.awal)/form2.fs;
    ListBox2.Items.Add('waktu awal = '+floatToStr(normtlt));
    ListBox2.Items.Add('waktu akhir = '+floatToStr(normtht));
    dur:=(normtht-normtlt);
    ListBox2.Items.Add('durasi = '+FloatToStr(dur)+' s');
    ListBox2.Items.Add('titik COG = ('+FloatToStr(sbx)+' , '+FloatToStr(sby)+')');

    sawal3:=StrToInt(Edit14.Text);
    sakhir3:=StrToInt(Edit15.Text);
    tawal3:=StrToInt(Edit16.Text);
    takhir3:=StrToInt(Edit17.Text);
    cog(sawal3,sakhir3,tawal3,takhir3);
    ListBox2.Items.Add('(3)');
    ListBox2.Items.Add('skala awal = '+IntToStr(sls));
    ListBox2.Items.Add('skala akhir = '+IntToStr(shs));
    ListBox2.Items.Add('reg. skala = '+IntToStr(shs-sls));
    normtlt:=(((form2.lebar)*tlt/100)+form2.awal)/form2.fs;
    normtht:=(((form2.lebar)*tht/100)+form2.awal)/form2.fs;
    ListBox2.Items.Add('waktu awal = '+floatToStr(normtlt));
    ListBox2.Items.Add('waktu akhir = '+floatToStr(normtht));
    dur:=(normtht-normtlt);
    ListBox2.Items.Add('durasi = '+FloatToStr(dur)+' s');
    ListBox2.Items.Add('titik COG = ('+FloatToStr(sbx)+' , '+FloatToStr(sby)+')');
    ListBox2.Items.Add('----------------');
  end;
end;

procedure TForm5.Button5Click(Sender: TObject);
begin
  cogreal;
end;

procedure TForm5.delay(lama:longint);
var ref:longint;
begin
  ref:=gettickcount;
  repeat application.processmessages;
  until ((gettickcount-ref)>=lama);
end;

procedure TForm5.displaycwt;
begin
// Find min and max values in "x" matrix
    xMin := cwt[1,1];
    xMax := cwt[1,1];
    FOR j := 1 TO RowCount DO
    BEGIN
      FOR i := 1 TO ColumnCount DO
      BEGIN
        IF   cwt[i,j] <= th
        THEN cwtth[i,j] := 0
        ELSE
          IF   cwt[i,j] > th
          THEN cwtth[i,j] := cwt[i,j]
      END
    END;

     Bitmap := TBitmap.Create;
    TRY
      Bitmap.Width  := ColumnCount;
      Bitmap.Height := RowCount;
      Bitmap.PixelFormat := pf24bit;

       // rainbow colors
         FOR j := 1 TO RowCount-1 DO
        BEGIN
          row := Bitmap.Scanline[j];
          FOR i := 1 TO ColumnCount-1 DO
          BEGIN
            RainbowColor((cwtth[i,j] - xMin)/(xMax - xMin),
                         Row[i].rgbtRed,
                         Row[i].rgbtGreen,
                         Row[i].rgbtBlue)
          END;
        END;

      Image4.Width  := 4*ColumnCount;
      Image4.Height := 3*RowCount;
      image4.Stretch := TRUE;
      Image4.Picture.Graphic := Bitmap

    FINALLY
      Bitmap.Free
    END;



    // Show color scale   COLOR
    Bitmap := TBitmap.Create;
    TRY
      Bitmap.Width  := Image3.Width;
      Bitmap.Height := Image3.Height;
      Bitmap.PixelFormat := pf24bit;

      // Don't bother trying to optimize this since only needed once
      FOR j := 0 to  Bitmap.Height-1   DO
      BEGIN

        Row := Bitmap.ScanLine[j];

        FOR i :=  0 to  Bitmap.Width-1  DO
        BEGIN


       RainbowColor((bitmap.Height-j)/(Bitmap.height-1),
                           Row[i].rgbtRed,
                           Row[i].rgbtGreen,
                           Row[i].rgbtBlue)

        END
      END;

     Image5.Picture.Graphic := Bitmap

    FINALLY
      Bitmap.Free
    END;
end;

procedure TForm5.threshold;
begin
series5.Clear;
th:=scrollbar1.Position;
rowcount:=100;
columncount:=100;
 FOR j := 1 TO RowCount DO
    BEGIN
      FOR i := 1 TO ColumnCount DO
      BEGIN
        IF   cwt[i,j] <= th
        THEN cwtth[i,j] := 0
        ELSE
          IF   cwt[i,j] > th
          THEN cwtth[i,j] := cwt[i,j];
          series5.AddXYZ(j,cwtth[j,i],i);
      END
    END;

     Bitmap := TBitmap.Create;
    TRY
      Bitmap.Width  := ColumnCount;
      Bitmap.Height := RowCount;
      Bitmap.PixelFormat := pf24bit;

       // rainbow colors
         FOR j := 1 TO RowCount-1 DO
        BEGIN
          row := Bitmap.Scanline[j];
          FOR i := 1 TO ColumnCount-1 DO
          BEGIN
            RainbowColor((cwtth[i,j] - xMin)/(xMax - xMin),
                         Row[i].rgbtRed,
                         Row[i].rgbtGreen,
                         Row[i].rgbtBlue)
          END;
        END;

      Image6.Width  := 4*ColumnCount;
      Image6.Height := 3*RowCount;
      image6.Stretch := TRUE;
      Image6.Picture.Graphic := Bitmap

    FINALLY
      Bitmap.Free
    END;
end;

procedure TForm5.cog(var b1,b2,b3,b4:Integer);
begin
//COGx
sig1:=0;
sig2:=0;

  for i:= b1 to b2  do
  begin
    for j:= b3 to b4 do
    begin
      if cwtth[j,i]>0 then//=1 then
      begin
        sig1:=sig1+(i*j*cwtth[j,i]);
        sig2:=sig2+(i*cwtth[j,i]);
      end;
    end;
  end;
sbx:=sig1/sig2;


//COGy
sig1:=0;
sig2:=0;
  for i:= b1 to b2  do
  begin
    for j:= b3 to b4 do
    begin
      if cwtth[j,i]>0 then//=1 then
      begin
        sig1:=sig1+(j*i*cwtth[j,i]);
        sig2:=sig2+(j*cwtth[j,i]);
      end;
    end;
  end;
sby:=sig1/sig2;

//ListBox1.Items.Add(FloatToStr(sbx)+' '+FloatToStr(sby));
Image6.Canvas.Pen.Color:=clWhite;
Image6.Canvas.Pen.Width:=3;
Image6.Canvas.MoveTo(Round(sbx),Round(sby));
Image6.Canvas.LineTo(Round(sbx),Round(sby));
Image4.Canvas.Pen.Color:=clWhite;
Image4.Canvas.Pen.Width:=3;
Image4.Canvas.MoveTo(Round(sbx),Round(sby));
Image4.Canvas.LineTo(Round(sbx),Round(sby));
//range//
Image6.Canvas.Pen.Width:=1;
Image4.Canvas.Pen.Width:=1;
Image6.Canvas.Pen.Color:=clGray;
Image4.Canvas.Pen.Color:=clGray;
for i:=b2 downto b1 do
begin
  for j:=b4 downto b3 do
  begin
    if cwtth[j,i]>0 then//=1 then
    begin
      sls:=i;
      slss:=j
    end;
  end;
end;
Image6.Canvas.MoveTo(slss,sls);
Image6.Canvas.LineTo(0,sls);
Image4.Canvas.MoveTo(slss,sls);
Image4.Canvas.LineTo(0,sls);
for i:=b1 to b2 do
begin
  for j:=b3 to b4 do
  begin
    if cwtth[j,i]>0 then//=1 then
    begin
      shs:=i;
      shss:=j;
    end;
  end;
end;
Image6.Canvas.MoveTo(shss,shs);
Image6.Canvas.LineTo(0,shs);
Image4.Canvas.MoveTo(shss,shs);
Image4.Canvas.LineTo(0,shs);
for j:=b4 downto b3 do
begin
  for i:=b2 downto b1 do
  begin
    if cwtth[j,i]>0 then//=1 then
    begin
      tlt:=j;
      tltt:=i;
    end;
  end;
end;
Image6.Canvas.MoveTo(tlt,tltt);
Image6.Canvas.LineTo(tlt,0);
Image4.Canvas.MoveTo(tlt,tltt);
Image4.Canvas.LineTo(tlt,0);
for j:=b3 to b4 do
begin
  for i:=b1 to b2 do
  begin
    if cwtth[j,i]>0 then//=1 then
    begin
      tht:=j;
      thtt:=i;
    end;
  end;
end;
Image6.Canvas.MoveTo(tht,thtt);
Image6.Canvas.LineTo(tht,0);
Image4.Canvas.MoveTo(tht,thtt);
Image4.Canvas.LineTo(tht,0);
end;

procedure tform5.cogreal;
var i,k,j,num_peak:integer;
begin
//listbox2.Clear;
listbox3.Clear;
a:=strtofloat (edit3.text);
da:=strtofloat (edit4.text);
columncount:=100;
rowcount:=100;
dt:=1/form2.fs;
siklus        := SpinEdit1.Value;
interval_COG  := round(ColumnCount/siklus);
Label23.Caption   := 'Interval COG = '+InttoStr(interval_COG);

   //----- Perhitungan Posisi Time & Scale Berdasarkan Thresholding -----//
  for k:=1 to siklus do
  begin
  num_pick := 1;
  for i := 0 to RowCount - 1 do       // Scale
  begin
    for j := ((k - 1) * interval_COG) to (k * interval_COG) - 1 do  // Translation
    begin
      if CWT[j, i] > th then          //ngitung jumlah nilai cwt yang lebih dari threshold
      begin
        point_k[num_pick] := j;
        point_x[num_pick] := i;       //point cwt yang lebih dari threshold  //pas cwt seng endi (tiap segmen warna)
        point_y[num_pick] := i;       //point cwt yang lebih dari threshold
        inc(num_pick);
      end;
    end;
  end;

   num_pick2 := 1;
  for j := ((k - 1) * interval_COG) to (k * interval_COG) - 1 do// 0 to ColumnCount - 1 do       // Scale
  begin
    for i := 0 to RowCount - 1 do  // Translation
    begin
      if CWT[j,i] > th then
      begin
        point_z[num_pick2]:=j;
        inc(num_pick2);
      end;
    end;
  end;


  XX1 := round(point_z[1]);
  XX2 := round(point_z[num_pick2-1]);
  YY1 := round(point_x[1]);
  YY2:=round(point_x[num_pick-1]);

  timeX1:= ((xx1*form2.lebar)/(columncount-1))*dt;//(point_z[1]/fs)*(ndat/columncount);
  timeX2:=((xx2*form2.lebar)/(columncount-1))*dt; //(point_z[num_pick2 - 1]/fs)*(ndat/columncount);
  scaleY1:= yy1;{a_awal+(yy1*da);}{(point_x[1]*da);}
  scaleY2:= yy2;{a_awal+(yy2*da);}{(point_x[num_pick-1]*da);}
  delta_t:= timeX2-timeX1;
  delta_s:= scaleY2-scaleY1;

  {listbox3.Items.Add('X1 = '+floattostr(timeX1));
  listbox3.Items.Add('X2 = '+floattostr(timeX2));
  listbox3.Items.Add('Y1 = '+floattostr(scaleY1));
  listbox3.Items.Add('Y2 = '+floattostr(scaleY2));
  listbox3.Items.Add('delta_t = '+floattostr(delta_t));
  listbox3.Items.Add('delta_s = '+floattostr(delta_s));   }

  // COG x
  temp1 := 0;
  temp2 := 0;
  for i := 1 to num_pick - 1 do
  begin
    temp1 := temp1 + (point_k[i] * point_y[i]);
    temp2 := temp2 + point_y[i];
  end;
  COGx := round(temp1/temp2);

  //----- COG y -----//
  temp3 := 0;
  temp4 := 0;
  for i := 1 to num_pick - 1 do
  begin
    temp3 := temp3 + point_k[i] * point_y[i];
    temp4 := temp4 + point_k[i];
  end;
  COG_y := round(temp3/temp4);
 { listbox3.Items.Add('COG_x(2D) = '+floattostr(COG_x));
  listbox3.Items.Add('COG_y(2D) = '+floattostr(COG_y));
  listbox3.Items.Add('COG_x(2D)(s) = '+floattostr(((COG_x)*form2.lebar/(columncount-1))*dt));
  listbox3.Items.Add('COG_y(2D)(Hz) = '+floattostr((0.849)/(a+COG_y*da)));   }

  //----- COG x -----//
  temp1 := 0;
  temp2 := 0;
  for i := 1 to num_pick - 1 do
  begin
    temp1 := temp1 + (point_k[i] * point_y[i] * cwt[round(point_k[i]),round(point_y[i])]);//temp1 + (point_k[i] * point_y[i]);
    temp2 := temp2 + point_y[i]*cwt[round(point_k[i]),round(point_y[i])];
  end;
  COG_x := round(temp1/temp2);

    //----- COG y -----//
  temp3 := 0;
  temp4 := 0;
  for i := 1 to num_pick - 1 do
  begin
    temp3 := temp3 + (point_k[i] * point_y[i] * cwt[round(point_k[i]),round(point_y[i])]);
    temp4 := temp4 + point_k[i]*cwt[round(point_k[i]),round(point_y[i])];
  end;
  COG_y := round(temp3/temp4);

    //----- COG z -----//
  temp3 := 0;
  temp4 := 0;
  for i := 1 to num_pick - 1 do
  begin
    temp3 := temp3 + (point_k[i] * point_y[i] * cwt[round(point_k[i]),round(point_y[i])]);
    temp4 := temp4 + point_k[i]*point_y[i];
  end;
  COG_z := round(temp3/temp4);

  //listbox4.Items.Add('COG_x(2D) = '+floattostr(COG_x));
  //listbox4.Items.Add('COG_y(2D) = '+floattostr(COG_y));
  {listbox3.Items.Add('COG_x(3D)(s) = '+floattostr((((COG_x)*form2.lebar)/(columncount-1))*dt));
  listbox3.Items.Add('COG_y(3D)(Hz) = '+floattostr((0.849)/(a+COG_y*da)));
  listbox3.Items.Add('COG_z(3D)(Hz) = '+floattostr(COG_z));}
  listbox3.Items.Add('----------------------------');

  COG_time    := COG_x;
  COG_scale   := COG_y;
  Edit13.Text := FloattoStr(COG_time);
  Edit14.Text := FloattoStr(COG_scale);
  COG_time1:=((COG_time*form2.lebar)/(columncount-1))*dt;
  COG_scale1:= COG_scale;//(COG_scale*da);
  frekuensicog:=(0.849)/(a+cog_scale1*da);
  COG_value:=CWT[round(COG_time),round(COG_scale)];

   with Image6.Canvas do
  begin
    // sumbu COG
    Pen.Color:=clyellow;
    MoveTo(round(COG_time), 0);
    LineTo(round(COG_time), round(COG_scale));
    MoveTo(0, round(COG_scale));
    LineTo(round(COG_time), round(COG_scale));

    // sumbu delta X
    Pen.Color:=clwhite;
    MoveTo(XX1,0);
    LineTo(XX1,300);

    Pen.Color:=clwhite;
    MoveTo(XX2,0);
    LineTo(XX2,300);

    // sumbu delta Y
    Pen.Color:=clwhite;
    MoveTo(0,YY1);
    LineTo(200,YY1);

    Pen.Color:=clwhite;
    MoveTo(0,YY2);
    LineTo(200,YY2);
  end;
   with Image4.Canvas do
  begin
    // sumbu COG
    Pen.Color:=clyellow;
    MoveTo(round(COG_time), 0);
    LineTo(round(COG_time), round(COG_scale));
    MoveTo(0, round(COG_scale));
    LineTo(round(COG_time), round(COG_scale));

    // sumbu delta X
    Pen.Color:=clwhite;
    MoveTo(XX1,0);
    LineTo(XX1,300);

    Pen.Color:=clwhite;
    MoveTo(XX2,0);
    LineTo(XX2,300);

    // sumbu delta Y
    Pen.Color:=clwhite;
    MoveTo(0,YY1);
    LineTo(200,YY1);

    Pen.Color:=clwhite;
    MoveTo(0,YY2);
    LineTo(200,YY2);
  end;
   listbox3.Items.Add('No = '+floattostr(k));
   listbox3.Items.Add('X1 = '+floattostr(timex1));
   listbox3.Items.Add('X2 = '+floattostr(timex2));
   listbox3.Items.Add('Y1 = '+floattostr(scaley1));
   listbox3.Items.Add('Y2 = '+floattostr(scaley2));
   listbox3.Items.Add('Durasi = '+floattostr(delta_t));
   listbox3.Items.Add('Delta_y = '+floattostr(delta_s));
   listbox3.Items.Add('COG_t = '+floattostr(COG_time1));
   listbox3.Items.Add('COG_s = '+floattostr(COG_scale1));
   listbox3.Items.Add('frekuensi = '+floattostr(frekuensicog));
   listbox3.Items.Add('COG_z = '+floattostr(COG_z));
   listbox3.Items.Add('----------------------------');
  //}
end;
end;
end.
