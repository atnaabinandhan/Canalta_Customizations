tableextension 50101 "Sales Setup Ext" extends "Sales & Receivables Setup"
{
    fields
    {
        field(50120; "Despatch Advice Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Despatch Advice Nos.';
            TableRelation = "No. Series";
        }
        field(50121; "Customer Offering Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Offering Nos.';
            TableRelation = "No. Series";
        }
    }
}