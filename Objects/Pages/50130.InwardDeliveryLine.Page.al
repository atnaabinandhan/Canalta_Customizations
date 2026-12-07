page 50130 " InwardDelivery Note Lines"
{
    PageType = ListPart;
    SourceTable = "Delivery Note Line";
    Caption = 'Inward Delivery Note Lines';
    AutoSplitKey = true;

    layout
    {
        area(content)
        {
            repeater(General)
            {

                field("Item Code"; Rec."Item Code")
                {
                    ApplicationArea = All;
                }

                field("Item Name"; Rec."Item Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("HSN Code"; Rec."HSN Code")
                {
                    ApplicationArea = All;
                    Editable = false;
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
                    Editable = false;
                }

                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }

                field("Receivable Qty"; Rec."Receivable Qty")
                {
                    ApplicationArea = All;
                }

                field(Value; Rec.Value)
                {
                    ApplicationArea = All;
                }

                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                }

                field(Send; Rec.Send)
                {
                    ApplicationArea = All;
                }

                field(Receive; Rec.Receive)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}