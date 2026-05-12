tableextension 50100 "Purchase & Payable Setup Ext" extends "Purchases & Payables Setup"
{
    fields
    {
        // Add changes to table fields here
        field(50100; "SubconBillNos"; Code[20])
        {
            Caption = 'Subcontracting Bill Nos';
            TableRelation = "No. Series".Code;
        }

    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}