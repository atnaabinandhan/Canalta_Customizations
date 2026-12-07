pageextension 50119 "AT GL Setup" extends "General Ledger Setup"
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

        }

        addafter("Tax Information")
        {
            group("Delivery Note Setup")
            {

                field("Delivery Note No.Series"; Rec."Outward Delivery Note Nos")
                {
                    ApplicationArea = All;
                }
                field("Inward Delivery Note Nos"; Rec."Inward Delivery Note Nos")
                {
                    ApplicationArea = all;
                }
                field("Department Dimension"; Rec."Department Dimension")
                {
                    ApplicationArea = All;
                }

            }
        }

    }
}