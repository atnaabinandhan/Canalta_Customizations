table 50107 "Customer Offering Entry Line"
{
    DataClassification = CustomerContent;
    Caption = 'Customer Offering Entry Lines';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "Customer Offering Entry Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(10; Product; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Product';
            TableRelation = "Item"."No.";

            trigger OnValidate()
            var
                RecItem: Record Item;
            begin
                if RecItem.get(Product) then begin
                    Grade := RecItem.Grade;
                end;
            end;
        }
        field(11; Grade; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Grade';
            Editable = false;
        }
        field(12; "Heat No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Heat No.';


        }
        field(13; Remarks; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Remarks';
        }

        field(15; Pour; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Pour';
            DecimalPlaces = 0 : 2;
        }
        field(16; Rejection; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Rejection';
            DecimalPlaces = 0 : 2;
        }
        field(17; Despatched; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Despatched';
            DecimalPlaces = 0 : 2;
        }
        field(18; Ready; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Ready';
            DecimalPlaces = 0 : 2;

            trigger OnValidate()

            begin
                if Ready > "O.A.Baln" then
                    Error('Ready quantity cannot be greater than O.A.Baln quantity.');
            end;
        }
        field(19; "O.A.Baln"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'O.A.Baln';
            DecimalPlaces = 0 : 2;
        }
        field(20; "Desp wt.kg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Desp wt.kg';
            DecimalPlaces = 0 : 2;
        }
        field(21; "O.A No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'O.A No';
        }
        field(22; "O.A Sl"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'O.A Sl';
        }
        field(23; Spl; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Spl';
        }
        field(24; Proforma; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Proforma';
        }
        field(25; "Pro Bal"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Pro Bal';
        }
        field(26; "LC No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'LC No';
        }
        field(27; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Posted';
            Editable = false;
        }

        field(28; "Prod. Ord NO"; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(29; "Prod. Ord Line No."; Integer)
        {
            DataClassification = ToBeClassified;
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

    trigger OnInsert()
    var
        CustomerOfferingLine: Record "Customer Offering Entry Line";
    begin
        if "Line No." = 0 then
            "Line No." := GetNextLineNo();

        CustomerOfferingLine.Reset();
        CustomerOfferingLine.SetRange("Document No.", "Document No.");
        CustomerOfferingLine.SetRange("Prod. Ord NO", "Prod. Ord NO");
        CustomerOfferingLine.SetRange("Prod. Ord Line No.", "Prod. Ord Line No.");
        if CustomerOfferingLine.FindSet() then begin
            Error('Duplicate entry; the production order Line already exists in this Customer offering lines.');
        end;
    end;

    local procedure GetNextLineNo(): Integer
    var
        CustomerOfferingLine: Record "Customer Offering Entry Line";
    begin
        CustomerOfferingLine.SetRange("Document No.", "Document No.");
        if CustomerOfferingLine.FindLast() then
            exit(CustomerOfferingLine."Line No." + 10000)
        else
            exit(10000);
    end;


}