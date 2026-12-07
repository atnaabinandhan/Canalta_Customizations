pageextension 50148 "AT GL Setup" extends "General Ledger Setup"
{
    layout
    {
        addlast(General)
        {

            field("AT Dispatch Template "; Rec."AT Dispatch Template")
            {
                ApplicationArea = all;
            }
            field("AT Dispatch Batch"; Rec."AT Dispatch Batch")
            {
                ApplicationArea = all;
            }
            group("Fast Delivery Note")
            {
                field("Delivery Note No.Series"; Rec."Delivery Note No.Series")
                {
                    ApplicationArea = All;
                }

                field("Department Dimension"; Rec."Department Dimension")
                {
                    ApplicationArea = All;
                }
            }
        }

    }
}