page 50003 "RJS Pack Sizes"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "RJS Pack Size";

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

                field("Net Weight (Kg)"; Rec."Net Weight (Kg)")
                {
                    ShowMandatory = true;
                }

                field("Packets Per Carton"; Rec."Packets Per Carton")
                {
                    ShowMandatory = true;
                }
            }
        }
    }
}