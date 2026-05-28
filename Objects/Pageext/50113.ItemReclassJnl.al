pageextension 50113 "AT Reclass Jnl" extends "Item Reclass. Journal"
{
    layout
    {
        addlast(Control1)
        {
            field("New Lot No."; Rec."New Lot No.") { applicationarea = all; Editable = true; }
        }
    }
}