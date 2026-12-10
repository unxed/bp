// EXPECT: error SAFE-S17
// ARGS: --typed --rtl @rtl@ -Fu@root@ -Fi@root@ -Fu@root@/safe -Fu@root@/ext -Fi@root@/safe -Fi@root@/ext
{ H21 (unxed/bp#218): identical managed field paths passed as const and var are aliases. }
program h21_field_var_alias_bad;

{$mode objfpc}{$H+}

uses
  SysUtils, BP;

type
  TBox = record
    Value: String;
  end;

procedure WriteAlias(var A: String; const S: String);
var
  Y: String;
begin
  A := '';
  Y := StringOfChar('#', 20) + IntToStr(Random(9));
  WriteLn('S = ', S);
  if Y = '' then
    WriteLn;
end;

var
  Box: TBox;

begin
  Box.Value := StringOfChar('a', 20) + IntToStr(Random(9));
  WriteAlias(Box.Value, Box.Value);
end.
