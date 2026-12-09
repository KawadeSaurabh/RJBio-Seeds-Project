table 50002 "RJS Stage"
{
    Caption = 'Stage';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
        }

        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }

        field(3; "Stage Type"; Enum "RJS Stage Type")
        {
            Caption = 'Stage Type';
        }

        field(4; "Inventory Posting Group"; Code[20])
        {
            Caption = 'Inventory Posting Group';
        }

        field(5; "Item Tracking Code"; Code[10])
        {
            Caption = 'Item Tracking Code';
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}