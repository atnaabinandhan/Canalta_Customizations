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
    }
}