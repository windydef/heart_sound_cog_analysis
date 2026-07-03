unit Unit3;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,unit2, Vcl.StdCtrls, VclTee.TeeGDIPlus,
  VCLTee.TeEngine, VCLTee.Series, Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart,math;

type
  TForm3 = class(TForm)
    GroupBox1: TGroupBox;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Chart1: TChart;
    Series1: TLineSeries;
    Chart2: TChart;
    Series2: TLineSeries;
    Chart3: TChart;
    Series3: TLineSeries;
    Chart4: TChart;
    Series4: TLineSeries;
    ListBox1: TListBox;
    GroupBox2: TGroupBox;
    Button4: TButton;
    Button5: TButton;
    Edit1: TEdit;
    Edit2: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Chart5: TChart;
    Series5: TLineSeries;
    procedure Button3Click(Sender: TObject);
    procedure filterbpf(var datareal : array of double);
    procedure Button1Click(Sender: TObject);
    procedure daubicis(var hitung : array of double;ndat: integer);
    procedure shannonenergy;
    procedure Button2Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure shannonn(x:array of double);
  private
    { Private declarations }
  public
    { Public declarations }
    y1,y2,h,g,a1,d1,a2,d2,a3,d3,a4,d4,shan:array[-21..10000] of double;
    sc:double;
    sinyalpotong: array [0..100000] of double;
    lebar,awal,akhir: integer;
    Es,es2:array of extended;
  end;

var
  Form3: TForm3;
  i,j:integer;

implementation

{$R *.dfm}
uses
unit4,unit5;

procedure TForm3.Button1Click(Sender: TObject);
begin
for i:= 0 to form2.lebar-1 do
  begin
    chart1.Series[0].AddXY(i/form2.fs,form2.sinyalpotong[i]);
  end;
filterbpf(form2.sinyalpotong);
end;

procedure TForm3.Button2Click(Sender: TObject);
begin
shannonenergy;
//shannonn(d4);
end;

procedure TForm3.Button3Click(Sender: TObject);
begin
chart2.series[0].Clear;
form4.Visible:=true;
daubicis(y2,form2.lebar);
end;

procedure TForm3.Button4Click(Sender: TObject);
begin
form5.Visible:=true;
end;

procedure TForm3.Button5Click(Sender: TObject);
begin
awal:=StrToInt(Edit1.Text);
akhir:=StrToInt(Edit2.Text);
lebar:=akhir-awal;
for i:=awal to akhir do
begin
  sinyalpotong[i-awal]:=form2.sinyal_rekam[i];
  chart5.series[0].AddXY(i,form2.sinyal_rekam[i]);
end;
for i := 0 to lebar-1 do
  begin
  form5.Chart2.Series[0].AddXY(i/form2.fs,sinyalpotong[i]);
  end;
end;

procedure TForm3.filterbpf(var datareal : array of double);
var r,teta,b,gain:Extended;
    n:Integer;
begin
chart3.Series[0].Clear;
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
  //Series7.AddXY(n,y1[n]);
end;
r:=0.88;
teta:=2*pi*20/1000;
b:= Cos(teta);
listbox1.Items.Add('Processing :');
listbox1.Items.Add('-BPF Filter Orde 8 Butterworth');
listbox1.Items.Add('-Daubicis');
listbox1.Items.Add('-Shannon');
listbox1.Items.Add('-Feature Extraction (CWT)');
listbox1.Items.Add('Info : ');
listbox1.Items.Add('lebar data :'+floattostr(form2.lebar));
listbox1.Items.Add('Fs : '+floattostr(form2.fs));
for n:=0 to 20 do
begin
  y2[-n]:=y2[0];
  y1[-n]:=y1[0];
end;
gain:=(1+8*r*cos(teta)+24*r*r*sqr(Cos(teta))+4*r*r+24*power(r,3)*cos(teta)+32*r*r*r*power(Cos(teta),3)+6*r*r*r*r+48*r*r*r*r*sqr(cos(teta))+16*r*r*r*r*power(Cos(teta),4)+24*power(r,5)*cos(teta)+32*power(r,5)*power(Cos(teta),3)+24*power(r,6)*sqr(Cos(teta))+4*power(r,6)+8*power(r,7)*cos(teta)+power(r,8))/256;
for n:=0 to form2.lebar-1 do
begin
  y2[n]:= 8*b*r*y2[n-1]-4*r*r*(6*b*b+1)*y2[n-2]+8*r*r*r*(3*b+4*b*b*b)*y2[n-3]-r*r*r*r*(6+48*b*b+16*b*b*b*b)*y2[n-4]+8*r*r*r*r*r*(3*b+4*b*b*b)*y2[n-5]-4*r*r*r*r*r*r*(6*b*b+1)*y2[n-6]+8*b*r*r*r*r*r*r*r*y2[n-7]-r*r*r*r*r*r*r*r*y2[n-8]+gain*(y1[n]-8*y1[n-1]+28*y1[n-2]-56*y1[n-3]+70*y1[n-4]-56*y1[n-5]+28*y1[n-6]-8*y1[n-7]+y1[n-8]);
  //Series7.AddXY(n,y2[n]);
end;
for n:=0 to form2.lebar-1 do
begin
  chart3.Series[0].AddXY(n/form2.fs,y2[n]);
end;
end;


procedure tform3.daubicis(var hitung: array of Double;ndat : integer);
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
       Chart2.Series[0].AddXY((i-1)*16/form2.fs,d4[i]);
    end;
end;

procedure TForm3.shannonenergy;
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
//Edit1.Text:=FloatToStr(mes);
//Edit2.Text:=FloatToStr(ses);
for i := 1 to k do
begin
  shan[i]:=(es[i]-mes)/ses;
  sc:=((form2.lebar)*(i-1)/(k-1))+form2.awal;
  //series8.AddXY((i*fs/(segakhir-segawal)),shan[i]);
  chart4.Series[0].AddXY(round(sc),shan[i]);
end;
end;


procedure tform3.shannonn(x:array of double);
var
 // Es,es2:array of extended;
  xnormalisasi:array of extended;
  shannonsegmen:array of extended;
  i,j,k,count,jumlahsegmen,sisa:integer;
  ratarata,deviasi,temp,maks:extended;
  treshold,maksimal2,maksimal:extended;
  window,overlap:double;
begin
  window:=0.02*form2.fs;//round(strtofloat(edit3.Text)*fs);
  overlap:=0.002*form2.fs;//round(strtofloat(edit4.Text)*fs);
  setlength(Es,form2.lebar);
  setlength(Es2,form2.lebar);
  setlength(xnormalisasi,form2.lebar);
  maksimal:=maxvalue(x);
  for i := 0 to form2.lebar-1 do
  begin
    xnormalisasi[i]:=x[i]/maksimal;
    //chart10.Series[0].AddXY(i/form2.fs,xnormalisasi[i]);
  end;
  for i := 0 to form2.lebar-1 do
  begin
    if xnormalisasi[i]=0 then
    begin
      xnormalisasi[i]:=0.01;
    end;
  end;
  for i := 0 to form2.lebar-1 do
  begin
    es[i]:=-sqr(xnormalisasi[i])*log10(sqr(xnormalisasi[i]));
  end;
  i:=-1;
  k:=0;
  while i<form2.lebar do
  begin
    if i>form2.lebar-round(window-1) then
    begin
      k:=k+1;
      break;
    end
    else
    begin
     for j := 0 to round(window-1) do
     begin
      i:=i+1;
     end;
    end;
    k:=k+1;
    i:=i-round(window-1)+round(overlap-1);
  end;
  setlength(shannonsegmen,k);
  i:=-1;
  k:=0;
  while i<form2.lebar do
  begin
    temp:=0;
    if i>form2.lebar-round(window-1) then
    begin
      for j:= i to form2.lebar-1 do
      begin
        temp:=temp+es[j];
      end;
      shannonsegmen[k]:=temp/window;
      k:=k+1;
      break;
    end
    else
    begin
     for j := 0 to round(window-1) do
     begin
      i:=i+1;
      temp:=temp+es[i];
     end;
     shannonsegmen[k]:=temp/window;
    end;
    k:=k+1;
    i:=i-round(window-1)+round(overlap-1);
  end;
  for i := 0 to form2.lebar-1 do
  begin
    es2[i]:=0;
  end;
  {ratarata:=mean(shannonsegmen);
  deviasi:=stddev(shannonsegmen);
  for i := 0 to k-1 do
  begin
    shannonsegmen[i]:=(shannonsegmen[i]-ratarata)/deviasi;
  end; }
  i:=-1;
  k:=0;
  while i<form2.lebar do
  begin
    if i>form2.lebar-round(window-1) then
    begin
      for j:= i to form2.lebar-1 do
      begin
        es2[j]:=es2[j]+shannonsegmen[k]
      end;
      k:=k+1;
      break;
    end
    else
    begin
     for j := 0 to round(window-1) do
     begin
      i:=i+1;
      es2[i]:=es2[i]+shannonsegmen[k];
     end;
    end;
    k:=k+1;
    i:=i-round(window-1)+round(overlap-1);
  end;
  maksimal2:=maxvalue(es2);
  for i := 0 to form2.lebar-1 do
  begin
    es2[i]:=es2[i]/maksimal2;
    chart4.Series[0].AddXY(i/form2.fs,es2[i]);
  end;
end;


end.
