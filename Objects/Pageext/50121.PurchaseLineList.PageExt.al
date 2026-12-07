pageextension 50121 "PurchaseLine ListExt" extends "Purchase Lines"
{
    layout
    {
        // Add changes to page layout here
        addafter("Line Amount")
        {
            field("Qty. to Receive"; Rec."Qty. to Receive") { ApplicationArea = all; }
            field("Qty. to Invoice"; Rec."Qty. to Invoice") { ApplicationArea = all; }
            field("Qty. Rcd. Not Invoiced"; Rec."Qty. Rcd. Not Invoiced") { ApplicationArea = all; }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}