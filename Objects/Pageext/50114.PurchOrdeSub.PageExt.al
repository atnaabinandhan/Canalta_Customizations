pageextension 50114 PurchaseLinePageExt extends "Purchase Order Subform"
{
    layout
    {
        addafter("Expected Receipt Date")
        {
            field("Remarks"; Rec."Remarks")
            {
                ApplicationArea = All;

            }
        }
    }
}
