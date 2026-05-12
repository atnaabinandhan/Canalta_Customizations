pageextension 50102 "Sales Setup Page Ext" extends "Sales & Receivables Setup"
{
    layout
    {
        addlast("Number Series")
        {
            field("Despatch Advice Nos."; Rec."Despatch Advice Nos.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number series for despatch advice documents.';
            }
            field("Customer Offering Nos"; Rec."Customer Offering Nos")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number series for customer offering documents.';
            }

        }
    }
}