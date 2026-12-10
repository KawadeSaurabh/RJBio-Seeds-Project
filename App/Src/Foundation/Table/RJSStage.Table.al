table 50002 "RJS Stage"
{
    Caption = 'Stage';
    DataClassification = CustomerContent;
    LookupPageId = "RJS Stages";
    DrillDownPageId = "RJS Stages";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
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
            TableRelation = "Inventory Posting Group";
        }

        field(5; "Item Tracking Code"; Code[10])
        {
            Caption = 'Item Tracking Code';
            TableRelation = "Item Tracking Code";
        }
    }

    keys
    {
        key(PK; "Code")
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
        // TODO Drop 1 (after Crop Stage exists): block delete if any RJS Crop Stage uses this Stage (MST-12)
    end;
}