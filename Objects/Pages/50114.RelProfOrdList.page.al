page 50114 "AT Rel production order lines"
{
    PageType = List;
    SourceTable = "Prod. Order Line";
    // SourceTableView = where(Status = const(Released));
    Caption = 'Released Production Order Lines';
    InsertAllowed = false;
    Editable = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item number.';
                }
                field("Description"; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description.';
                }
                field("Heat No."; Rec."Heat No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity.';
                }

            }
        }
    }


}