// EXPECT: error SAFE-S17
// ARGS: --typed --rtl @rtl@ -Fu@root@ -Fi@root@ -Fu@root@/safe -Fu@root@/ext -Fi@root@/safe -Fi@root@/ext
{ H21 (unxed/bp#218): procedure values must preserve const/var alias checks. }
program h21_procvar_alias_bad;

{$mode objfpc}{$H+}

uses
  SysUtils, BP;

type
  TWriteAlias = procedure(var A: String; const S: String);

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
  X: String;
  Writer: TWriteAlias;

begin
  X := StringOfChar('a', 20) + IntToStr(Random(9));
  Writer := @WriteAlias;
  Writer(X, X);
end.
