table 50001 "RJS Crop Group"
{
    Caption = 'RJS Crop Group';
    DataClassification = CustomerContent;
    LookupPageId = "RJS Crop Groups";
    DrillDownPageId = "RJS Crop Groups";

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }

        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; Code, Description)
        {

        }
    }

    trigger OnDelete()
    begin
        // TODO Drop 1 (after Crop table exists): block delete if any RJS Crop uses this Crop Group
    end;

}