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
        }
    }
}