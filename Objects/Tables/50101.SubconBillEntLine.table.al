table 50101 "Subcontracting Bill Line"
{
    Caption = 'Subcontracting Bill Line';
    DataClassification = CustomerContent;


    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Subcontracting Bill Header";
            DataClassification = CustomerContent;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(3; "PO No."; Code[35])
        {
            Caption = 'PO No.';
            DataClassification = CustomerContent;
        }
        field(4; "SL No."; Integer)
        {
            Caption = 'SL No.';
            DataClassification = CustomerContent;
        }
        field(5; "Product Code"; Code[20])
        {
            Caption = 'Product Code';
            DataClassification = CustomerContent;

        }
        field(6; "Product Name"; Text[100])
        {
            Caption = 'Product Name';
            DataClassification = CustomerContent;
        }
        field(7; "Pour QTY"; Decimal)
        {
            Caption = 'Pour QTY';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(8; "Balance QTY"; Decimal)
        {
            Caption = 'Balance QTY';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(9; "Send QTY"; Decimal)
        {
            Caption = 'Send QTY';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                if "Send QTY" > "Balance QTY" then
                    Error('Send QTY cannot be greater than Balance QTY.');
                CalculateTotalWeight();
            end;

        }
        field(10; "Unit Weight"; Decimal)
        {
            Caption = 'Unit Weight';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(11; "Total Wt"; Decimal)
        {
            Caption = 'Total Wt';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(12; "Percentage %"; Decimal)
        {
            Caption = 'Percentage %';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(13; Rate; Decimal)
        {
            Caption = 'Rate';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(14; Remarks; Text[100])
        {
            Caption = 'Remarks';
            DataClassification = CustomerContent;
        }
        field(15; "Prod. Ord No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Prod. Ord Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Posted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Heat No."; Code[20])
        {
            Caption = 'Heat No.';
            DataClassification = ToBeClassified;
        }
        field(19; "Grade"; Code[20])
        {
            Caption = 'Grade';
            DataClassification = ToBeClassified;
        }
        field(20; "Pour Date"; Date)
        {
            Caption = 'Pour Date';
            DataClassification = ToBeClassified;
        }
        field(21; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Entry No.';
            Editable = false;
        }
        field(22; "Prod. Order No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Prod Order No.';
            Editable = false;
        }
        field(23; "Prod. Order Line No."; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Prod Order Line No.';
            Editable = false;
        }

    }

    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }


    local procedure CalculateTotalWeight()
    begin
        "Total Wt" := "Send QTY" * "Unit Weight";
    end;
}