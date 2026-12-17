table 50003 "RJS Crop"
{
    DataClassification = CustomerContent;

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

        field(3; "Crop Group Code"; Code[20])
        {
            Caption = 'Crop Group Code';
            TableRelation = "RJS Crop Group";
        }

        field(4; "Business Vertical"; Enum "RJS Business Vertical")
        {
            Caption = 'Business Vertical';
        }

        field(5; "Base Unit Of Measure"; Code[10])
        {
            Caption = 'Base Unit Of Measure';
            TableRelation = "Unit of Measure";
        }
        field(6; "Gen.Prod.Posting Group"; Code[20])
        {
            Caption = 'Gen.Prod.Posting Group';
            TableRelation = "Gen. Business Posting Group";
        }

        field(7; "Blocked"; Boolean)
        {
            Caption = 'Blocked';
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
}