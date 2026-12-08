table 50000 "RJS Season"
{
    DataClassification = CustomerContent;
    Caption = 'Season';
    LookupPageId = "RJS Season List";
    DrillDownPageId = "RJS Season List";

    fields
    {
        field(1; Code; Code[10])
        {
            DataClassification = CustomerContent;
            NotBlank = true;
            Caption = 'Code';

            trigger OnValidate()
            begin
                ValidateSeasonCode();
            end;
        }

        field(2; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }

        field(3; "Season Type"; Enum "RJS Season Type")
        {
            DataClassification = CustomerContent;
            Editable = false;
            Caption = 'Season Type';
        }

        field(4; "Season Year"; Integer)
        {
            DataClassification = CustomerContent;
            Editable = false;
            Caption = 'Season Year';
        }

        field(5; "Starting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Date';

            trigger OnValidate()
            begin
                CheckDates();
                CheckDatesOverlap();
            end;
        }

        field(6; "Ending Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Ending Date';

            trigger OnValidate()
            begin
                CheckDates();
                CheckDatesOverlap();
            end;
        }

        field(7; Status; Enum "RJS Season Status")
        {
            DataClassification = CustomerContent;
            Editable = false;
            Caption = 'Status';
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
    trigger OnInsert()
    begin
        ValidateSeasonCode();
        CheckDates();
        CheckDatesOverlap();
    end;

    trigger OnRename()
    var
        CodeRenameErr: Label 'You cannot rename season %1 to %2 because season codes are permanent. Create season %2 as a new season, and delete %1 if it is not used yet.';
    begin
        if xRec.Code <> Rec.Code then
            Error(CodeRenameErr, xRec.Code, Rec.Code);
    end;

    local procedure CheckDates()
    var
        DateAlignErr: Label 'Ending date %1 must be on or after Starting Date %2.';
    begin
        if (Rec."Starting Date" <> 0D) and (Rec."Ending Date" <> 0D) then
            if Rec."Ending Date" < Rec."Starting Date" then
                Error(DateAlignErr, Rec."Ending Date", Rec."Starting Date");
    end;

    local procedure ValidateSeasonCode()
    var
        Regex: Codeunit Regex;
        Year: Text;
        SeasonYear: Integer;
        EmptyCodeErr: Label 'Code should not be blanks';
        SeasonCodeErr: Label 'Entered Season %1 is wrong. Season should start with K, R, or S and last two digits of year';
    begin
        if Rec.Code = '' then
            Error(EmptyCodeErr);

        // Restricting to get  
        if not Regex.IsMatch(Rec.Code, '^[KRS][0-9]{2}$') then
            Error(SeasonCodeErr, Rec.Code);

        // if Format(Rec.Code).StartsWith('K') then
        //     Rec."Season Type" := Enum::"RJS Season Type"::Kharif
        // else if Format(Rec.Code).StartsWith('R') then
        //     Rec."Season Type" := Enum::"RJS Season Type"::Rabi
        // else if Format(Rec.Code).StartsWith('S') then
        //     Rec."Season Type" := Enum::"RJS Season Type"::Summer;

        case CopyStr(Rec.Code, 1, 1) of
            'K':
                Rec."Season Type" := Enum::"RJS Season Type"::Kharif;
            'R':
                Rec."Season Type" := Enum::"RJS Season Type"::Rabi;
            'S':
                Rec."Season Type" := Enum::"RJS Season Type"::Summer;
        end;

        Year := '20' + CopyStr(Rec.Code, 2, 2);
        Evaluate(SeasonYear, Year);
        Rec."Season Year" := SeasonYear;
    end;

    local procedure CheckDatesOverlap()
    var
        SeasonRecord: Record "RJS Season";
        SeasonOverlapErr: Label 'The dates of season %1 overlap with season %2 (%3 to %4).',
        Comment = '%1 = Current Season Code, %2 = Conflicting Season Code, %3 = Conflicting Starting Date, %4 = Conflicting Ending Date';
    begin
        if (Rec."Starting Date" = 0D) or (Rec."Ending Date" = 0D) then
            exit;

        SeasonRecord.SetFilter(SeasonRecord.Code, '<>%1', Rec.Code);
        SeasonRecord.SetRange(SeasonRecord."Season Type", Rec."Season Type");
        SeasonRecord.SetFilter(SeasonRecord."Ending Date", '>=%1', Rec."Starting Date");
        SeasonRecord.SetFilter(SeasonRecord."Starting Date", '<=%1', Rec."Ending Date");

        if SeasonRecord.FindFirst() then
            Error(SeasonOverlapErr, Rec.Code, SeasonRecord.Code, SeasonRecord."Starting Date", SeasonRecord."Ending Date");
    end;

    procedure CloseSeason()
    var
        SeasonAlreadyClosedErr: Label 'Season %1 is already closed.';
        BlankDtErr: Label 'Both dates should be filled.';
    begin
        if (Rec.Status = Rec.Status::Closed) then
            Error(SeasonAlreadyClosedErr, Rec.Code);
        // if ((Rec."Starting Date" = 0D) or (Rec."Ending Date" = 0D)) then
        // Error(BlankDtErr);
        Rec.TestField("Starting Date");
        Rec.TestField("Ending Date");
        Rec.Status := Rec.Status::Closed;
        Rec.Modify(true);
    end;

    procedure ReOpenSeason()
    var
        SeasonOpenErr: Label 'Season %1 is already open';
    begin
        if Rec.Status = Rec.Status::Open then
            Error(SeasonOpenErr, Rec.Code);
        Rec.Status := Rec.Status::Open;
        Rec.Modify(true);
    end;
}