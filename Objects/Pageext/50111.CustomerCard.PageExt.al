pageextension 50149 Customer_Card_Ext extends "Customer Card"
{
    layout
    {
        // Add changes to page layout here
        addlast(General)
        {
            field(Spilt; Rec.Spilt)
            {
                ApplicationArea = all;
            }
        }
    }


}