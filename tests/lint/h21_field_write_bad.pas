// EXPECT: error SAFE-S17
// ARGS: --typed --rtl @rtl@ -Fu@root@ -Fi@root@ -Fu@root@/safe -Fu@root@/ext -Fi@root@/safe -Fi@root@/ext
{ H21 (unxed/bp#218): a routine writing the same managed field passed as const is unsafe. }
program h21_field_write_bad;

{$mode objfpc}{$H+}

uses
  SysUtils, BP;

type
  TBox = record
    Value: String;
  end;

var
  Box: TBox;

procedure ReplaceBoxValue(const S: String);
begin
  Box.Value := StringOfChar('#', 20);
  WriteLn(S);
end;

begin
  Box.Value := StringOfChar('a', 20);
  ReplaceBoxValue(Box.Value);
end.
