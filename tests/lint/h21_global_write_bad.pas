// EXPECT: error SAFE-S17
// ARGS: --typed --rtl @rtl@ -Fu@root@ -Fi@root@ -Fu@root@/safe -Fu@root@/ext -Fi@root@/safe -Fi@root@/ext
{ H21 (unxed/bp#218): a routine that writes a global must not receive it as an uncounted const argument. }
program h21_global_write_bad;

{$mode objfpc}{$H+}

uses
  SysUtils, BP;

var
  G: String;

procedure PrintG(const S: String);
begin
  G := StringOfChar('#', 20);
  WriteLn(S);
end;

begin
  G := StringOfChar('a', 20);
  PrintG(G);
end.
