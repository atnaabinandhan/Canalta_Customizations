pageextension 50122 "PostedPurchasereceipt PageExt" extends "Posted Purchase Receipts"
{
    layout
    {
        // Add changes to page layout here
        addafter("No.")
        {
            field("PostingDate"; Rec."Posting Date")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}