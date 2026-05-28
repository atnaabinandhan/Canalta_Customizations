table 50110 "AT Sales Oder Swap"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Sr No."; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Serial No.';
        }
        field(2; "Planned Sales Order"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Planned Sales Order';
        }
        field(3; "Planned Sales order Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Item No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Item;
        }
        field(5; "Grade"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Planned Heat No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Planned Prod. Ord No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Planned Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }

        field(9; "Swaping Sales Order"; Code[20])
        {
            DataClassification = ToBeClassified;
            // TableRelation = "Sales Line"."Document No." where("Order Type" = filter("Document Entry Document Type"::Order), "Outstanding Quantity" = filter(> 0), "Document No." <> field("Sales Order No.")
        }
        field(10; "Swaping Sales Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Swaping Heat No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Swaping Prod. Ord No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Swapped Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()

            begin
                if "Swapped Qty" = "Planned Quantity" then
                    "Swaped" := true;
            end;
        }
        field(14; "Reverse Swapped Qty"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()

            begin
                if "Reverse Swapped Qty" = "Planned Quantity" then
                    "Reverse Swaped" := true;
            end;
        }
        field(15; "Swaped"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Reverse Swaped"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Sr No.")
        {
            Clustered = true;
        }
    }



    trigger OnInsert()
    var
        SalesSwap: Record "AT Sales Oder Swap";
    begin
        SalesSwap.Reset();
        if SalesSwap.FindLast() then
            "Sr No." := SalesSwap."Sr No." + 1
        else
            "Sr No." := 1;
    end;


}