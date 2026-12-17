page 50006 "RJS Crop List"
{
    Caption = 'RJS Crop List';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "RJS Crop";
    CardPageId = "RJS Crop Card";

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

                field("Crop Group Code"; Rec."Crop Group Code")
                {
                    ShowMandatory = true;
                }

                field("Business Vertical"; Rec."Business Vertical")
                {

                }

                field("Base Unit Of Measure"; Rec."Base Unit Of Measure")
                {

                }

                field("Gen.Prod.Posting Group"; Rec."Gen.Prod.Posting Group")
                {
                    ShowMandatory = true;
                }

                field(Blocked; Rec.Blocked)
                {

                }
            }
        }
    }
}