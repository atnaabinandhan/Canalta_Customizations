pageextension 50117 ItemListExt extends "Item List"
{
    layout
    {
        addafter(Description)
        {
            field("Active Drawing No."; Rec."Active Drawing No.")
            {
                ApplicationArea = All;
            }

            field("Active Revision No."; Rec."Active Revision No.")
            {
                ApplicationArea = All;
            }
        }
    }
}