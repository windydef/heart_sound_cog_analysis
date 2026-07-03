unit Unit2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, VclTee.TeeGDIPlus, Vcl.StdCtrls,
  ALBasicAudioOut, ALAudioOut, LPComponent, SLCommonFilter, SLBasicGenericReal,
  SLGenericReal, ALCommonSplitter, ALAudioToReal, ALCommonPlayer, ALWavePlayer,
  Mitov.Types, TLBasicTimingFilter, TLClockGen, Mitov.VCLTypes, VCL.LPControl,
  SLControlCollection, LPControlDrawLayers, SLBasicDataDisplay, SLDataDisplay,
  SLDataChart, SLScope, VCLTee.TeEngine, VCLTee.Series,math,dspinterface,
  ExtCtrls,ComCtrls, VCLTee.TeeProcs,
  VCLTee.Chart, VCLTee.TeeSurfa;

type
  TForm2 = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    SLScope1: TSLScope;
    TabSheet2: TTabSheet;
    Label6: TLabel;
    GroupBox2: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    GroupBox3: TGroupBox;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Button1: TButton;
    Button6: TButton;
    Chart1: TChart;
    Series1: TLineSeries;
    ScrollBar1: TScrollBar;
    Label8: TLabel;
    ScrollBar2: TScrollBar;
    Label7: TLabel;
    Chart3: TChart;
    Series3: TLineSeries;
    Label5: TLabel;
    SaveDialog1: TSaveDialog;
    SLGenericReal2: TSLGenericReal;
    ALWavePlayer1: TALWavePlayer;
    TLClockGen1: TTLClockGen;
    SLGenericReal1: TSLGenericReal;
    ALWavePlayer2: TALWavePlayer;
    ALAudioToReal1: TALAudioToReal;
    ALAudioOut1: TALAudioOut;
    GroupBox1: TGroupBox;
    Button7: TButton;
    Button8: TButton;
    Button9: TButton;
    Button11: TButton;
    Chart2: TChart;
    Chart4: TChart;
    Chart5: TChart;
    Series2: TLineSeries;
    Series4: TLineSeries;
    ListBox1: TListBox;
    Series5: TLineSeries;
    Chart6: TChart;
    Series6: TLineSeries;
    Chart7: TChart;
    Series7: TLineSeries;
    Button12: TButton;
    Button14: TButton;
    Button10: TButton;
    Edit1: TEdit;
    Label3: TLabel;
    Series8: TPointSeries;
    Series9: TLineSeries;
    procedure SLGenericReal2ProcessData(Sender: TObject;
      InBuffer: ISLRealBuffer; var OutBuffer: ISLRealBuffer;
      var SendOutputData: Boolean);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure SLGenericReal1ProcessData(Sender: TObject;
      InBuffer: ISLRealBuffer; var OutBuffer: ISLRealBuffer;
      var SendOutputData: Boolean);
    procedure ALWavePlayer2Progress(Sender: TObject; SartSample,
  EndSample, CurrenSample: Int64);
    procedure SLScope1Cursors0MouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ALWavePlayer2Stop(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure savedata;
    procedure Button6Click(Sender: TObject);
    procedure ScrollBar1Change(Sender: TObject);
    procedure ScrollBar2Change(Sender: TObject);
   // procedure Button10Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure Button11Click(Sender: TObject);
    procedure filterbpf(var datareal : array of double);
    procedure daubicis(var hitung : array of double;ndat: integer);
    procedure shannonenergy;
    procedure Button12Click(Sender: TObject);
    procedure Button14Click(Sender: TObject);
    procedure Button10Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    awal,akhir,lebar: integer;
    fs: double;
    sinyal_rekam,sinyalpotong : array [0..100000] of double;
    sc:double;
    Es,es2:array of extended;
    y1,y2,h,g,a1,d1,a2,d2,a3,d3,a4,d4,shan:array[-21..10000] of double;
  end;
  TYPE
    TRGBTripleArray = ARRAY[WORD] OF TRGBTriple;
    pRGBTripleArray = ^TRGBTripleArray;
var
  Form2: TForm2;
  jumlahdata,i,count: integer;
  fnm : textfile;
  f,f1,f2,amp,amp1,amp2,awal,akhir, lebar: integer;
  input : array [0..100000] of real;
  h,n,m,jumlah_data,columncount,rowcount,max,min: Integer;
  w: TextFile;
  letter: Char;
  per: Real;
  sinyal,fk,potong,potongim,potongre: array [0..5000] of Extended;
  cwtre,cwtim,cwt:array[0..5000,0..5000] of extended;
  input1,input2,input3:array [0..5000] of Extended;
  filename,filename4,filename6,filesuara:TextFile;
  center,maxi,durasi:double;
  j,k,dattemp:integer;
  tk,scale:array [0..20000]of extended;
  xMin,xMax:double;
  z:array [-100..8000,-100..8000] of double;
  suara:array[-20..80000] of double;
  imaginer,magnitudo,amplitudo,dalamakar: array[-10..80000] of double;

   ndatxx:integer;
  // fc,gain_filter,theta,r,zcx_max,meanlp2,stdlp2:extended;
  temp,temp3,temp4,temp5,g,mse,rxx_pitch:extended;
  flag,nl,nh,n_segmen,l,ll,orde,lag,p,jumlah_segmen:integer;
  x_lpf,ex_baru,yy_baru,tanda,zcx,rxx1,a1,ax1,x,aa:array[0..80000]of extended;
  ai:double;
  sinusinput : array [0..100000] of double;
  www,cwt2:array[0..3000,0..1000] of double;

  a,da,rem,imm,temp1,temp2,tx,mor : Extended;

  num_pick,pick :integer;
  cog_x,cog_y :  double;
  delta_s,delta_t,axis_x1,axis_x2,axis_y1,axis_y2,data_x,data_y : double;

  siklus, select, interval_COG: integer;

  fs,timex1,timex2,cog_value,scaley1,scaley2,cog_z,cog_time1,cog_scale1,frekuensicog:double;
  re_mother,im_mother,x1,mother,time:array[0..2000] of double;
  cwtree,cwtimm,cwtt,cwt1,cwtth:array[0..100,0..100] of double;
  mag,point_k,point_z: array [0..10000] of real;
  num_pick2: integer;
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

 //----- Variabel COG -----//
  point_x, point_y,low1,low2,high1,high2 : array[-50..21600] of double;
  data_t, data_s, thresholding : double;
  COGx, COGy : integer;
  COG_time, COG_scale : double;
  im : array of real;


implementation

{$R *.dfm}
uses
    SpectraLibrary,   // RainbowColor
    GraphicsMathLibrary,unit3,        //TMatrix
    GraphicsPrimitivesLibrary,unit4,unit5;  //TPantoGraph


{procedure TForm2.Button10Click(Sender: TObject);
begin
  form3.Visible:=true;
end;}


procedure TForm2.Button10Click(Sender: TObject);
var
maksimal,tres : extended;
hitungjml : integer;
logic: array of extended;
begin
series8.Clear;
  maksimal:= maxvalue(shan);
  tres:=(strtofloat(edit1.Text)/100)*maksimal;
  hitungjml:=0;
  j:=0;
  setlength(logic,k);
  for i := 1 to k do
  begin
     sc:=((form2.lebar)*(i-1)/(k-1))+form2.awal;
     if (shan[i] > tres) then logic[i]:= 80
     else logic[i]:= 0;
     if ( (shan[i]> tres) and (shan[i-1]<tres) ) then
     begin
       series8.AddXY((round(sc)/fs)-0.026,tres);
      // series8.AddXY((round(sc)/fs),tres);
     end;
     if ( (shan[i]<tres) and (shan[i-1]>tres) ) then
     begin
       series8.AddXY((round(sc)/fs)-0.017,tres);
       //series8.AddXY((round(sc)/fs),tres);
     end;
  end;

  for i := 1 to k do
  begin
     sc:=((form2.lebar)*(i-1)/(k-1))+form2.awal;
     series9.AddXY((round(sc)/fs)-0.026, logic[i])
  end;
  {for i := 1 to k do
  begin
    sc:=((form2.lebar)*(i-1)/(k-1))+form2.awal;
    if (shan[i]>tres) and (hitungjml=0) then
    begin
      j:=j+1;
      series8.AddXY(round(sc)/fs,shan[i]);
      hitungjml:=hitungjml+1;
    end;
    if (shan[i]<tres) and (hitungjml=1) then
    begin
      hitungjml:=0;
    end;
  end;}
  series8.Title:= 'Onset/Offset';
  series9.Title:= 'Threshold';
end;

procedure TForm2.Button11Click(Sender: TObject);
begin
  {awal:=StrToInt(Edit1.Text);
  akhir:=StrToInt(Edit2.Text);
  lebar:=akhir-awal; }

  for i:=awal to akhir do
  begin
    sinyalpotong[i-awal]:=form2.sinyal_rekam[i];
    series7.AddXY(i/fs,form2.sinyal_rekam[i]);
  end;
  for i := 0 to lebar-1 do
  begin
    form5.Chart2.Series[0].AddXY(i/form2.fs,sinyalpotong[i]);
  end;
end;

procedure TForm2.Button12Click(Sender: TObject);
begin
  form4.Visible:=true;
end;

procedure TForm2.Button14Click(Sender: TObject);
begin
  form5.Visible:=true;
end;

procedure TForm2.Button1Click(Sender: TObject);
begin
  Button1.Enabled := False;
  ALWavePlayer1.Start();
  TLClockGen1.Start();
end;


procedure TForm2.Button2Click(Sender: TObject);
begin
  ALWavePlayer2.Resume();
  ALWavePlayer2.Start();
  Button2.Enabled := False;
  Button3.Enabled := True;
  Button4.Enabled := True;
end;

procedure TForm2.Button3Click(Sender: TObject);
begin
  ALWavePlayer2.Pause();
  Button3.Enabled := False;
  Button4.Enabled := True;
end;

procedure TForm2.Button4Click(Sender: TObject);
begin
  ALWavePlayer2.Resume();
  Button4.Enabled := False;
  Button3.Enabled := True;
end;

procedure TForm2.Button5Click(Sender: TObject);
begin
  ALWavePlayer2.Enabled:=false;
  ALWavePlayer1.Enabled:=false;
end;

procedure TForm2.Button6Click(Sender: TObject);
begin
  savedata;
end;

procedure TForm2.Button7Click(Sender: TObject);
begin
  filterbpf(form2.sinyalpotong);
end;

procedure TForm2.Button8Click(Sender: TObject);
begin
  series5.Clear;
  daubicis(y2,form2.lebar);
end;

procedure TForm2.Button9Click(Sender: TObject);
begin
  shannonenergy;
  series6.Title:= 'Shannon';
end;

procedure TForm2.ScrollBar1Change(Sender: TObject);
begin
series3.Clear;
series2.Clear;
scrollbar1.Max:=jumlahdata;
akhir:=scrollbar2.Position;
awal:=scrollbar1.Position;
label5.Caption:='Upper bound = '+inttostr(awal);
label8.Caption:='lower bound = '+inttostr(akhir);
lebar:= akhir-awal;
label7.Caption:= 'N Data = '+inttostr(lebar);
  for i := awal to akhir do
   begin
    sinyalpotong[i-awal]:=sinyal_rekam[i];
  end;
  for i := 0 to lebar-1 do
  begin
    series2.AddXY(i/fs,sinyalpotong[i]);
    series3.AddXY(i/fs,sinyalpotong[i]);
  end;
end;

procedure TForm2.ScrollBar2Change(Sender: TObject);
begin
series3.Clear;
series2.Clear;
scrollbar2.Max:=jumlahdata;
akhir:=scrollbar2.Position;
awal:=scrollbar1.Position;
label5.Caption:='Upper bound = '+inttostr(awal);
label8.Caption:='Lower bound = '+inttostr(akhir);
lebar:= akhir-awal;
label7.Caption:= 'N Data = '+inttostr(lebar);
 for i := awal to akhir do
    begin
    sinyalpotong[i-awal]:=sinyal_rekam[i];
  end;
  for i := 0 to lebar-1 do
  begin
    series2.AddXY(i/fs,sinyalpotong[i]);
    series3.AddXY(i/fs,sinyalpotong[i]);
  end;
end;


procedure TForm2.SLGenericReal1ProcessData(Sender: TObject;
  InBuffer: ISLRealBuffer; var OutBuffer: ISLRealBuffer;
  var SendOutputData: Boolean);
begin
    SLScope1.Channels[ 0 ].Data.AddYData( InBuffer.Read(), InBuffer.GetSize() );
     for i := 0 to InBuffer.GetSize() - 1 do
     begin
       sinyal_rekam[count]:=inbuffer.Items[i];
       count:=count+1;
     end;
    jumlahdata:=count;
    label2.Caption:='Data =   '+inttostr(jumlahdata);
    fs:= slgenericreal2.SampleRate;
    label1.Caption:='Sampling Rate =  '+floattostr( fs);
end;

procedure TForm2.SLGenericReal2ProcessData(Sender: TObject;
  InBuffer: ISLRealBuffer; var OutBuffer: ISLRealBuffer;
  var SendOutputData: Boolean);
var
  i: Integer;
begin
   slscope1.channels [0].data.addyData (inbuffer.Read(),inbuffer.getsize());
end;

procedure TForm2.ALWavePlayer2Progress(Sender: TObject; SartSample,
  EndSample, CurrenSample: Int64);
begin
   SLScope1.Cursors[ 0 ].Position.X := CurrenSample;
end;

procedure TForm2.SLScope1Cursors0MouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
   ALWavePlayer2.CurrentSample := Round( SLScope1.Cursors[ 0 ].Position.X );
end;

procedure TForm2.ALWavePlayer2Stop(Sender: TObject);
begin
   Button5.Enabled := False;
   Button2.Enabled := True;
   Button3.Enabled := False;
   Button4.Enabled := False;
end;

procedure TForm2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   TLClockGen1.Stop();
   ALWavePlayer1.OnStop := NIL;
   ALWavePlayer2.OnStop := NIL;
end;

procedure TForm2.FormCreate(Sender: TObject);
begin
   alwaveplayer1.Enabled:= false;
   alwaveplayer2.Enabled:=false;
end;

procedure tform2.savedata;
begin
   if Savedialog1.Execute then
   begin
    assignfile(fnm,Savedialog1.filename);
    rewrite(fnm);
    for i:= 0 to jumlahdata-1 do
    begin
      writeln (fnm,floattostr(sinyal_rekam[i]));
      series1.AddXY(i/fs,sinyal_rekam[i]);
    end;
   end;
   closefile (fnm);
end;

procedure TForm2.filterbpf(var datareal : array of double);
var r,teta,b,gain:Extended;
    n:Integer;
begin
  series4.Clear;
  r:=0.48;
  teta:=2*pi*330/1000;
  b:= Cos(teta);

  for n:=0 to 20 do
  begin
    y1[-n]:=y1[0];
    datareal[-n]:=datareal[0];
  end;
  gain:=(1-8*r*cos(teta)+24*r*r*sqr(Cos(teta))+4*r*r-24*power(r,3)*cos(teta)-32*r*r*r*power(Cos(teta),3)+6*r*r*r*r+48*r*r*r*r*sqr(cos(teta))+16*r*r*r*r*power(Cos(teta),4)-24*power(r,5)*cos(teta)-32*power(r,5)*power(Cos(teta),3)+24*power(r,6)*sqr(Cos(teta))+4*power(r,6)-8*power(r,7)*cos(teta)+power(r,8))/256;

  for n:=0 to form2.lebar-1 do
  begin
    y1[n]:= 8*b*r*y1[n-1]-4*r*r*(6*b*b+1)*y1[n-2]+8*r*r*r*(3*b+4*b*b*b)*y1[n-3]-r*r*r*r*(6+48*b*b+16*b*b*b*b)*y1[n-4]+8*r*r*r*r*r*(3*b+4*b*b*b)*y1[n-5]-4*r*r*r*r*r*r*(6*b*b+1)*y1[n-6]+8*b*r*r*r*r*r*r*r*y1[n-7]-r*r*r*r*r*r*r*r*y1[n-8]+gain*(datareal[n]+8*datareal[n-1]+28*datareal[n-2]+56*datareal[n-3]+70*datareal[n-4]+56*datareal[n-5]+28*datareal[n-6]+8*datareal[n-7]+datareal[n-8]);
  end;
  r:=0.88;
  teta:=2*pi*20/1000;
  b:= Cos(teta);

  for n:=0 to 20 do
  begin
    y2[-n]:=y2[0];
    y1[-n]:=y1[0];
  end;
  gain:=(1+8*r*cos(teta)+24*r*r*sqr(Cos(teta))+4*r*r+24*power(r,3)*cos(teta)+32*r*r*r*power(Cos(teta),3)+6*r*r*r*r+48*r*r*r*r*sqr(cos(teta))+16*r*r*r*r*power(Cos(teta),4)+24*power(r,5)*cos(teta)+32*power(r,5)*power(Cos(teta),3)+24*power(r,6)*sqr(Cos(teta))+4*power(r,6)+8*power(r,7)*cos(teta)+power(r,8))/256;

  for n:=0 to form2.lebar-1 do
  begin
    y2[n]:= 8*b*r*y2[n-1]-4*r*r*(6*b*b+1)*y2[n-2]+8*r*r*r*(3*b+4*b*b*b)*y2[n-3]-r*r*r*r*(6+48*b*b+16*b*b*b*b)*y2[n-4]+8*r*r*r*r*r*(3*b+4*b*b*b)*y2[n-5]-4*r*r*r*r*r*r*(6*b*b+1)*y2[n-6]+8*b*r*r*r*r*r*r*r*y2[n-7]-r*r*r*r*r*r*r*r*y2[n-8]+gain*(y1[n]-8*y1[n-1]+28*y1[n-2]-56*y1[n-3]+70*y1[n-4]-56*y1[n-5]+28*y1[n-6]-8*y1[n-7]+y1[n-8]);
  end;

  for n:=0 to form2.lebar-1 do
  begin
    series4.AddXY(n/form2.fs,y2[n]);
  end;
end;


procedure tform2.daubicis(var hitung: array of Double;ndat : integer);
begin
  h[0]:= (1+sqrt(3))/(4*sqrt(2));
  h[1]:= (3+sqrt(3))/(4*sqrt(2));
  h[2]:= (3-sqrt(3))/(4*sqrt(2));
  h[3]:= (1-sqrt(3))/(4*sqrt(2));

  for i:= 0 to 3 do
    begin
      g[i]:=power(-1,i)*h[3-i];
    end;

//decomposition level 1

  for i:= 1 to (ndat div 2) do
    begin
      a1[i]:=0;
      d1[i]:=0;
      for j := 0 to 3 do
        begin
          a1[i] := a1[i]+h[j]*hitung[2*i+j];
          d1[i] := d1[i]+g[j]*hitung[2*i+j];
        end;
    form4.Chart1.Series[0].AddXY((i-1)*2/form2.fs,d1[i]);
    end;

//decomposition level 2
  for i:= 1 to (ndat div 4) do
    begin
      a2[i]:= 0.0;
      d2[i]:= 0.0;
      for j:= 0 to 3 do
        begin
          a2[i]:= a2[i]+h[j]*a1[2*i+j];
          d2[i]:= d2[i]+g[j]*a1[2*i+j];
        end;
        form4.Chart2.Series[0].AddXY((i-1)*4/form2.fs,d2[i]);
    end;

  //decomposition level 3
  for i:= 1 to (ndat div 8) do
    begin
      a3[i]:= 0.0;
      d3[i]:= 0.0;
      for j:= 0 to 3 do
        begin
          a3[i]:= a3[i]+h[j]*a2[2*i+j];
          d3[i]:= d3[i]+g[j]*a2[2*i+j];
        end;
        form4.Chart3.Series[0].AddXY((i-1)*8/form2.fs,d3[i]);
    end;

      //decomposition level 4
  for i:= 1 to (ndat div 16) do
    begin
      a4[i]:= 0.0;
      d4[i]:= 0.0;
      for j:= 0 to 3 do
        begin
          a4[i]:= a4[i]+h[j]*a3[2*i+j];
          d4[i]:= d4[i]+g[j]*a3[2*i+j];
        end;
       form4.Chart4.Series[0].AddXY((i-1)*16/form2.fs,d4[i]);
       series5.AddXY((i-1)*16/form2.fs,d4[i]);
    end;
end;

procedure TForm2.shannonenergy;
var na,es: array [0..10000] of double;
    nmax,win,temp,mes,ses:Double;
    ii: Integer;
begin
  nmax:=0;
  for i:=0 to form2.lebar-1 do
  begin
    IF d4[i] > nmax THEN nmax := d4[i];
  end;

  for i:=0 to form2.lebar do
  begin
    na[i]:=y2[i]/nmax;
  end;

  win :=round(0.02*form2.fs);
  ii:=1;
  k:=1;
  while ii<(form2.lebar) do
  begin
    temp:=0;
    for ii := ii to round(ii+win) do
    begin
       if ((na[ii]) <> 0) then
       begin
         temp:=temp+(sqr(na[ii])*log10(sqr(na[ii])));
       end
       else
       begin
         temp:=0;
       end;
    end;
    es[k]:=-(1/win)*temp;
  //series8.AddXY(k,Es[k]);
    ii:=ii+round(win/2);
    inc(k);
  end;

  mes:=mean(es);
  ses:=stddev(es);
  listbox1.Items.Add('Mean Es(t) = '+floattostr(mes));
  listbox1.Items.Add('Stdv Es(t) = '+floattostr(ses));

  for i := 1 to k do
  begin
    shan[i]:=(es[i]-mes)/ses;
    sc:=((form2.lebar)*(i-1)/(k-1))+form2.awal;
    //series8.AddXY((i*fs/(segakhir-segawal)),shan[i]);
    series6.AddXY(round(sc)/fs,shan[i]);
  end;
end;

end.
