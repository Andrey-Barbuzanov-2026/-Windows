unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type

  { TForm1 }

  TForm1 = class(TForm)
    But10: TButton;
    But11: TButton;
    But12: TButton;
    But13: TButton;
    But14: TButton;
    But15: TButton;
    But16: TButton;
    But17: TButton;
    But18: TButton;
    But19: TButton;
    But2: TButton;
    But20: TButton;
    But21: TButton;
    But22: TButton;
    But3: TButton;
    But4: TButton;
    But5: TButton;
    But6: TButton;
    But7: TButton;
    But8: TButton;
    But9: TButton;
    Edit1: TEdit;
    procedure Button17Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure But19Click(Sender: TObject);     // Корень
    procedure But20Click(Sender: TObject);     // Сброс
    procedure But21Click(Sender: TObject);     // Равно
    procedure But22Click(Sender: TObject);     // Удаление символа
    procedure ClickBut(Sender: TObject);       // Цифры
    procedure But4Click(Sender: TObject);      // Знаки
    procedure ButSqrClick(Sender: TObject);    // ДОПИСАТЬ ЭТУ СТРОКУ (x^2)
    procedure ButOneDivXClick(Sender: TObject); // ДОПИСАТЬ ЭТУ СТРОКУ (1/x)
  private

  public

  end;

var
  Form1: TForm1;
  a, b, c : Real;        // Ваши переменные для вычислений
  znak : String;         // Переменная для знака операции
  NewNumber : Boolean;   // Флаг ввода нового числа

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.Button17Click(Sender: TObject);
begin

end;

// Выполняется автоматически при старте программы
procedure TForm1.FormCreate(Sender: TObject);
begin
  NewNumber := True;
  Edit1.Text := '0';
end;

procedure TForm1.ButOneDivXClick(Sender: TObject);
begin
  a := StrToFloat(Edit1.Text); // Берём число с экрана
  if a <> 0 then
  begin
    c := 1 / a;                 // Делим 1 на число
    Edit1.Text := FloatToStr(c); // Выводим результат обратно
    NewNumber := True;           // Следующий ввод начнет новое число
  end
  else
    ShowMessage('Ошибка: деление на ноль!');
end;

procedure TForm1.ButSqrClick(Sender: TObject);
begin
  a := StrToFloat(Edit1.Text); // Исправлено на Edit1
  c := sqr(a);
  Edit1.Text := FloatToStr(c); // Исправлено на Edit1
  NewNumber := True;
end;

procedure TForm1.But19Click(Sender: TObject);
begin
  a := StrToFloat(Edit1.Text); // Исправлено на Edit1
  if a >= 0 then
  begin
    c := sqrt(a);
    Edit1.Text := FloatToStr(c); // Исправлено на Edit1
    NewNumber := True;
  end
  else
    ShowMessage('Ошибка: Нельзя извлечь корень из отрицательного числа!');
end;

procedure TForm1.But20Click(Sender: TObject);
begin
  Edit1.Clear; // Исправлено на Edit1
  a := 0;
  b := 0;
  c := 0;
  Edit1.Text := '0'; // Исправлено на Edit1
  NewNumber := True;
end;

procedure TForm1.ClickBut(Sender: TObject);
begin
  if NewNumber then
  begin
    Edit1.Text := ''; // Исправлено на Edit1
    NewNumber := False;
  end;
  if Edit1.Text = '0' then Edit1.Text := ''; // Исправлено на Edit1
  Edit1.Text := Edit1.Text + (Sender as TButton).Caption; // Исправлено на Edit1
end;

procedure TForm1.But4Click(Sender: TObject);
begin
  a := StrToFloat(Edit1.Text); // Исправлено на Edit1
  znak := (Sender as TButton).Caption;
  NewNumber := True;
end;

procedure TForm1.But21Click(Sender: TObject);
begin
  if znak = '' then Exit;
  b := StrToFloat(Edit1.Text); // Исправлено на Edit1
  case znak of
    '+': c := a + b;
    '-': c := a - b;
    '*': c := a * b;
    '/':
      begin
        if b <> 0 then
          c := a / b
        else
        begin
          ShowMessage('Ошибка: деление на ноль!');
          Exit;
        end;
      end;
  end;
  Edit1.Text := FloatToStr(c); // Исправлено на Edit1
  NewNumber := True;
end;

procedure TForm1.But22Click(Sender: TObject);
var
  str : String;
begin
  str := Edit1.Text; // Исправлено на Edit1
  if str <> '' then
    Delete(str, Length(str), 1);
  if str = '' then str := '0';
  Edit1.Text := str; // Исправлено на Edit1
end;

end.

