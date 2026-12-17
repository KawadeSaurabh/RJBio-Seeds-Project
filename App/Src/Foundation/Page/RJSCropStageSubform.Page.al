page 50004 "RJS Crop Stage Subform"
{
    Caption = 'RJS Crop Stage Subform';
    PageType = ListPart;
    SourceTable = "RJS Crop Stage";
    ApplicationArea = All;
    // UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Sequence No."; Rec."Sequence No.")
                {

                }

                field("Stage Code"; Rec."Stage Code")
                {

                }

                field("Stage Type"; Rec."Stage Type")
                {

                }

                field(Blocked; Rec.Blocked)
                {

                }
            }
        }
    }
}