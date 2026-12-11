table 50005 "RJS Pack Size"
{
    Caption = 'RJS Pack Size';
    DataClassification = CustomerContent;
    LookupPageId = "RJS Pack Sizes";
    DrillDownPageId = "RJS Pack Sizes";

    fields
    {
        field(1; Code; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }

        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }

        field(3; "Net Weight (Kg)"; Decimal)
        {
            Caption = 'Net Weight(KG)';
            MinValue = 0.001;
            DecimalPlaces = 0 : 3;
        }

        field(4; "Packets Per Carton"; Integer)
        {
            Caption = 'Packets Per Carton';
            MinValue = 1;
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
        fieldgroup(DropDown; Code, Description, "Net Weight (Kg)")
        {

        }
    }
    trigger OnDelete()
    begin
        // TODO Drop 2: block delete if any RJS Variety Pack Size uses this Pack Size (MST-15)
    end;
}