table 50113 "Delivery Note Line"
{
    Caption = 'Delivery Note Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Delivery Note Header"."No.";
            Editable = false;
        }

        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }

        field(3; "Item Code"; Code[20])
        {
            Caption = 'Item Code';
            TableRelation = Item."No.";
            trigger OnValidate()
            var
                ItemRec: Record Item;
            begin
                if ItemRec.Get("Item Code") then begin
                    "Item Name" := ItemRec.Description;
                    "HSN Code" := ItemRec."HSN/SAC Code";
                    Unit := ItemRec."Base Unit of Measure";
                end else begin
                    "Item Name" := '';
                    "HSN Code" := '';
                    Unit := '';

                end;
            end;
        }

        field(4; "Item Name"; Text[100])
        {
            Caption = 'Item Name';
            Editable = false;
        }

        field(5; "HSN Code"; Code[20])
        {
            Caption = 'HSN Code';
            Editable = false;
        }

        field(6; "Heat No."; Code[50])
        {
            Caption = 'Heat No.';
            TableRelation = "Item Ledger Entry"."Lot No." where("Item No." = field("Item Code"));

            trigger OnLookup()
            var
                ItemLedgerEntry: Record "Item Ledger Entry";
            begin
                ItemLedgerEntry.SetRange("Item No.", "Item Code");
                ItemLedgerEntry.SetFilter("Remaining Quantity", '<>0');
                ItemLedgerEntry.SetFilter("Lot No.", '<>%1', '');

                if Page.RunModal(Page::"Item Ledger Entries", ItemLedgerEntry) = Action::LookupOK then
                    "Heat No." := ItemLedgerEntry."Lot No.";
            end;
        }
        field(7; Quantity; Decimal)
        {
            Caption = 'Qty';
        }

        field(8; Unit; Code[10])
        {
            Caption = 'Unit';
            Editable = false;
        }

        field(9; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Returnable,NonReturnable;
        }

        field(10; "Receivable Qty"; Decimal)
        {
            Caption = 'Receivable Qty';
        }

        field(11; Value; Decimal)
        {
            Caption = 'Value';
        }

        field(12; Remarks; Text[100])
        {
            Caption = 'Remarks';
        }

        // field(13; Send; Boolean)
        // {
        //     Caption = 'Send';
        // }
        // field(14; Receive; Boolean)
        // {
        //     Caption = 'Receive';
        // }
        field(15; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionMembers = "",Inward,Outward;
        }
        field(16; "Source Document"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Source Document Type';
            OptionMembers = "",Inward,Outward;
        }
        field(17; "Source Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Source Document Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Posted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Available QTY"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Document Type", "Document No.", "Line No.")
        {
            Clustered = true;
        }


    }
    // trigger OnInsert()
    // var
    //     DeliveryLine: Record "Delivery Note Line";
    // begin
    //     DeliveryLine.SetRange("Document No.", "Document No.");

    //     if DeliveryLine.FindLast() then
    //         "Line No." := DeliveryLine."Line No." + 1000
    //     else
    //         "Line No." := 1000;
    // end;

}