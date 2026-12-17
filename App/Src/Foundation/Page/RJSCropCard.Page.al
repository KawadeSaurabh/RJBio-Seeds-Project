page 50005 "RJS Crop Card"
{
    Caption = 'RJS Crop Card';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "RJS Crop";

    layout
    {
        area(Content)
        {
            group(General)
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

                }

                field(Blocked; Rec.Blocked)
                {

                }
            }
            part(CropStage; "RJS Crop Stage Subform")
            {
                ApplicationArea = All;
                SubPageLink = "Code" = field("Code");
            }
        }
    }
}