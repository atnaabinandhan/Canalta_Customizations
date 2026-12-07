pageextension 50123 "Workcenter" extends "Work Center Card"
{
    layout
    {
        addlast(General)
        {
            field("Template Code"; Rec."Template Code")
            {
                ApplicationArea = all;
            }
        }
    }

}