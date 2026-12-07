page 50999 "RJS Season List"
{
    Caption = 'RJS Season List';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "RJS Season";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Season Type"; Rec."Season Type")
                {
                    ApplicationArea = All;
                }

                field("Season Year"; Rec."Season Year")
                {
                    ApplicationArea = All;
                }

                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = All;
                }

                field("Ending Date"; Rec."Ending Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
            }
        }

    }
    actions
    {
        area(Processing)
        {
            action("Test Season")
            {
                trigger OnAction()
                var
                    SeasonCodeUnit: Codeunit "RJS Season Temp Test";
                begin
                    SeasonCodeUnit.Run();
                end;
            }
            action("Close Season")
            {
                Caption = 'Close Season';
                ApplicationArea = All;
                Image = Close;
                trigger OnAction()
                var
                    ConfirmMsg: Label 'Do you want to close the season %1?';
                begin
                    CurrPage.SaveRecord();
                    if Confirm(ConfirmMsg, false, Rec.Code) then
                        Rec.CloseSeason();
                end;
            }

            action("ReOpen Season")
            {
                Caption = 'ReOpen Season';
                ApplicationArea = All;
                Image = Open;
                trigger OnAction()
                var
                    ReopenSeasonQst: Label 'Do you want to open season? %1';
                begin
                    CurrPage.SaveRecord();
                    if Confirm(ReopenSeasonQst, false, Rec.Code) then
                        Rec.ReOpenSeason();
                end;

            }
        }
        area(Promoted)
        {
            actionref(CloseSeasonPromoted; "Close Season")
            {

            }

            actionref(OpenSeasonPromoted; "ReOpen Season")
            {

            }
        }
    }

}

