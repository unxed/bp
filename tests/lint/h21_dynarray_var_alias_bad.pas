// EXPECT: error SAFE-S17
// ARGS: --typed --rtl @rtl@ -Fu@root@ -Fi@root@ -Fu@root@/safe -Fu@root@/ext -Fi@root@/safe -Fi@root@/ext
{ H21 (unxed/bp#218): a dynamic array passed as constref and var is uncounted. }
program h21_dynarray_var_alias_bad;

{$mode objfpc}{$H+}

uses
  SysUtils, BP;

type
  TStringArray = array of String;

procedure WriteAlias(var A: TStringArray; constref S: TStringArray);
var
  Y: TStringArray;
begin
  A := nil;
  SetLength(Y, 1);
  Y[0] := '#' + IntToStr(Random(9));
  WriteLn(S[0]);
end;

var
  X: TStringArray;

begin
  SetLength(X, 1);
  X[0] := 'a' + IntToStr(Random(9));
  WriteAlias(X, X);
end.
