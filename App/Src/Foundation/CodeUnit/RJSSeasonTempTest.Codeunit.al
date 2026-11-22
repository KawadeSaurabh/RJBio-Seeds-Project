codeunit 50999 "RJS Season Temp Test"
{
    trigger OnRun()
    begin
        TestA();
    end;

    local procedure TestA()
    begin
        Season.Init();
        Season.Code := 'X99';
        Season.Insert(true);
    end;

    var
        myInt: Integer;
        Season: Record "RJS Season";
}