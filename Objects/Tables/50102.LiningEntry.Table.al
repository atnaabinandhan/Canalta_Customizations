table 50102 "AT Lining Entry"
{
    DataClassification = CustomerContent;
    Caption = 'Lining Entry';

    fields
    {
        field(1; "Routing No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Routing No.';
            TableRelation = "Routing Line"."Routing No.";

        }
        field(2; "Running Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Running Line No.';

        }
        field(3; "Running Heating No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Running Heating No.';
        }
        field(10; "Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date';
        }
        field(20; Remarks; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Remarks';
        }

    }


    keys
    {
        key(PK; "Routing No.", "Running Line No.", "Running Heating No.")
        {
            Clustered = true;
        }
    }
}