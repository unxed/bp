// EXPECT: clean
// ARGS: --typed --rtl @rtl@ -Fu@root@ -Fi@root@ -Fu@root@/safe -Fu@root@/ext -Fi@root@/safe -Fi@root@/ext
{ H21 (unxed/bp#218): writing one field must not make a different const field an alias. }
program h21_distinct_fields_ok;

{$mode objfpc}{$H+}

uses
  SysUtils, BP;

type
  TBox = record
    First: String;
    Second: String;
  end;

procedure WriteFirst(var Target: String; const Snapshot: String);
begin
  Target := '';
  WriteLn(Snapshot);
end;

var
  Box: TBox;

begin
  Box.First := 'first';
  Box.Second := 'second';
  WriteFirst(Box.First, Box.Second);
end.
