// EXPECT: error SAFE-S17
// ARGS: --typed --rtl @rtl@ -Fu@root@ -Fi@root@ -Fu@root@/safe -Fu@root@/ext -Fi@root@/safe -Fi@root@/ext
{ H21 (unxed/bp#218): a transitive write to a global must not invalidate an uncounted const argument. }
program h21_transitive_global_write_bad;

{$mode objfpc}{$H+}

uses
  SysUtils, BP;

var
  G: String;

procedure RewriteG;
begin
  G := StringOfChar('#', 20);
end;

procedure PrintG(const S: String);
begin
  RewriteG;
  WriteLn(S);
end;

begin
  G := StringOfChar('a', 20);
  PrintG(G);
end.
