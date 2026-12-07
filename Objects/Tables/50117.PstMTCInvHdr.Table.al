table 50117 "Pst MTC Invoice Header"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Invoice No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Invoice No.';
        }
        field(2; "Product"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "PO.No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "TC No."; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "TC Head"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "DIN EN 10204 - 3.1","DIN EN 10204 - 3.2";
            OptionCaption = 'DIN EN 10204 - 3.1,DIN EN 10204 - 3.2';

            trigger OnValidate()
            begin
                UpdateTCGradeStandard();
            end;
        }
        field(6; "Standard"; Text[100])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                UpdateTCGradeStandard();
            end;
        }
        field(7; "T.C Grade & Standard"; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Single Value"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Impact Avg"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "HeatTreatment"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Hardness"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "BHN";
            OptionCaption = 'BHN';
        }
        field(12; "Yield Proof"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "0.2% proof";
            OptionCaption = '0.2% proof';
        }
        field(13; "Impact Value"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "State Of Delivery"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Tested"; Text[100])
        {
            DataClassification = ToBeClassified;
            TableRelation = Operator;
        }
        field(16; "Invoice Line No."; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Invoice Line No.';
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Invoice No", "Invoice Line No.")
        {
            Clustered = true;
        }
    }

    procedure UpdateTCGradeStandard()
    var
        RecSalesInvLine: Record "Sales Invoice Line";
        StandardMaterial: Text;
    begin
        Clear(StandardMaterial);

        if RecSalesInvLine.Get("Invoice No", "Invoice Line No.") then
            StandardMaterial := RecSalesInvLine."Standard Material";

        "T.C Grade & Standard" := CopyStr(DelChr(Format(Standard) + ' ' + Format("TC Head") + ' ' + StandardMaterial, '<>', ' '), 1, MaxStrLen("T.C Grade & Standard"));
    end;
}