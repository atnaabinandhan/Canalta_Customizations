tableextension 50110 PurchaseLineExt extends "Purchase Line"
{
    fields
    {
        field(50100; "Remarks"; Text[250])
        {
            Caption = 'Remarks';
            DataClassification = ToBeClassified;
        }
    }
}