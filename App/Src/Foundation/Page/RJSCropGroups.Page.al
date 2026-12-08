page 50001 "RJS Crop Groups"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "RJS Crop Group";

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
            }
        }
    }
}