page 50138 "Pos Outward Delivery Lines"
{
    PageType = ListPart;
    SourceTable = "Delivery Note Line";
    Caption = 'Posted Outward Delivery Note Lines';
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;


    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = all;
                }
                field("Item Code"; Rec."Item Code")
                {
                    ApplicationArea = All;
                }
                field("Item Name"; Rec."Item Name")
                {
                    ApplicationArea = All;
                }
                field("HSN Code"; Rec."HSN Code")
                {
                    ApplicationArea = All;
                }
                field("Heat No."; Rec."Heat No.")
                {
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field(Unit; Rec.Unit)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Receivable Qty"; Rec."Receivable Qty")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Value; Rec.Value)
                {
                    ApplicationArea = All;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
