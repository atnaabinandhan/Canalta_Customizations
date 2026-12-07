tableextension 50109 "AT GL Setup" extends "General Ledger Setup"
{
    fields
    {
        field(50100; "AT Dispatch Template"; code[10])
        {
            DataClassification = ToBeClassified;
            Caption = 'Dispatch Template';
            TableRelation = "Item Journal Template".Name where(Type = const(Transfer));
        }
        field(50102; "AT Dispatch Batch"; code[10])
        {
            DataClassification = ToBeClassified;
            Caption = 'Dispatch Batch';
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("AT Dispatch Template"));
        }
        field(50103; "Outward Delivery Note Nos"; Code[20])
        {
            Caption = 'Delivery Note No. Series';
            TableRelation = "No. Series";
        }

        field(50104; "Department Dimension"; Code[20])
        {
            Caption = 'Department Dimension';
            TableRelation = Dimension.Code;
        }
        field(50105; "Inward Delivery Note Nos"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
    }
}