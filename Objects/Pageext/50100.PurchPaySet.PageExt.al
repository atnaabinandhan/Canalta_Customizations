pageextension 50100 "Purchase & Payable Page ext" extends "Purchases & Payables Setup"
{
    layout
    {
        // Add changes to page layout here
        addlast("Number Series")
        {
            field("Subcon Bill Nos"; Rec.SubconBillNos)
            {
                ApplicationArea = All;
                Caption = 'Subcontracting Bill Nos.';
                ToolTip = 'Specifies the number series for Subcontracting Bill Entries.';
            }
        }
    }
}