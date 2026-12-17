table 50004 "RJS Crop Stage"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            TableRelation = "RJS Crop";
        }

        field(2; "Stage Code"; Code[10])
        {
            Caption = 'Stage Code';
            NotBlank = true;
            TableRelation = "RJS Stage";
        }

        field(3; "Stage Type"; Enum "RJS Stage Type")
        {
            Caption = 'Stage Type';
            Editable = false;
        }

        field(4; "Sequence No."; Integer)
        {
            Caption = 'Sequence No.';
            MinValue = 1;
        }

        field(5; "Blocked"; Boolean)
        {
            Caption = 'Blocked';
        }
    }

    keys
    {
        key(PK1; Code)
        {
            Clustered = true;
        }

        key(PK2; "Stage Code")
        {

        }
    }
}