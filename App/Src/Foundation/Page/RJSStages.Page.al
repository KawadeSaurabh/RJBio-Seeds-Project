page 50002 "RJS Stages"
{
    Caption = 'RJS Stages';
    ApplicationArea = All;
    PageType = List;
    UsageCategory = Lists;
    SourceTable = "RJS Stage";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Code; Rec.Code)
                {

                }

                field(Description; Rec.Description)
                {

                }

                field("Stage Type"; Rec."Stage Type")
                {

                }
                field("Inventory Posting Group"; Rec."Inventory Posting Group")
                {
                    ShowMandatory = true;
                }
                field("Item Tracking Code"; Rec."Item Tracking Code")
                {
                    ShowMandatory = true;
                }
            }

        }
    }

}