table 50118 "Pst MTC Invoice Line"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(2; "Invoice Line No."; Integer)
        {
            Caption = 'Invoice Line No.';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; "Remarks"; Text[1024])
        {
        }
    }

    keys
    {
        key(PK; "Document No.", "Invoice Line No.", "Line No.")
        {
            Clustered = true;
        }
    }
}