table 50105 "Despatch Advice Lines"
{
    DataClassification = CustomerContent;
    Caption = 'Despatch Advice Lines';


    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            TableRelation = "Despatch Advice Header"."No.";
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
        // field(14; SPL; Text[50])
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'SPL';
        // }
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
            trigger OnValidate()

            begin
                if Ready > "O.A.Baln" then
                    Error('Ready quantity cannot be greater than O.A.Baln quantity.');
            end;
        }
        field(20; "Desp wt.kg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Desp wt.kg';
            DecimalPlaces = 0 : 2;
        }
        field(21; "O.A No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'O.A No.';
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
        field(26; "LC No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'LC No.';
        }
        field(27; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Posted';
            Editable = false;
        }

        field(28; "Prod. Ord No."; Code[20])
        {
            DataClassification = ToBeClassified;
            // Editable = false;
        }
        field(29; "Prod. Ord Line No."; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }

        field(7; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "Despatch Advice";
            Editable = false;
        }
        field(30; "ILE Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(31; "Sales Order No."; code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(32; "Sales Order Line No."; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(33; "Swaped Line"; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(34; "Swaped Order No."; code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(35; "Swaped Order Line No."; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(36; "Reversal Swap"; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(37; "Reversal Order No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(38; "Reversal Order Line No."; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(39; "Swap Balance Qty"; Decimal)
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
        DespatchAdviceLines: Record "Despatch Advice Lines";
    begin
        if "Line No." = 0 then
            "Line No." := GetNextLineNo();

        // DespatchAdviceLines.Reset();
        // DespatchAdviceLines.SetRange("Document No.", "Document No.");
        // DespatchAdviceLines.SetRange("Prod. Ord No.", "Prod. Ord No.");
        // DespatchAdviceLines.SetRange("Prod. Ord Line No.", "Prod. Ord Line No.");
        DespatchAdviceLines.SetRange("ILE Entry No.", "ILE Entry No.");
        DespatchAdviceLines.SetRange(Posted, false);
        if DespatchAdviceLines.FindSet() then begin
            Error('Duplicate entry; the production order Line already exists in despatch advice.Document No.: %1', DespatchAdviceLines."Document No.");
        end;
    end;

    trigger OnDelete()
    var
        DespSplReq: Record "AT desptach spl. requirments";
    begin
        DespSplReq.Reset();
        DespSplReq.SetCurrentKey("Document No.", "Document Line No.");
        DespSplReq.SetRange("Document No.", Rec."Document No.");
        DespSplReq.SetRange("Document Line No.", Rec."Line No.");
        // true: run OnDelete so the Dispatched flag on the journal lines is reset
        if DespSplReq.findset() then
            DespSplReq.DeleteAll(true);

    end;

    local procedure GetNextLineNo(): Integer
    var
        DespatchAdviceLines: Record "Despatch Advice Lines";
    begin
        DespatchAdviceLines.SetRange("Document No.", "Document No.");
        if DespatchAdviceLines.FindLast() then
            exit(DespatchAdviceLines."Line No." + 10000)
        else
            exit(10000);
    end;


}