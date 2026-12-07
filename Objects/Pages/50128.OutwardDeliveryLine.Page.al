page 50128 "Outward Delivery Note Lines"
{
    PageType = ListPart;
    SourceTable = "Delivery Note Line";
    Caption = 'Delivery Note Lines';
    // AutoSplitKey = true;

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

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        DeliveryNoteLine: Record "Delivery Note Line";
    begin
        // Rec."Document Type" := Rec."Document Type"::Outward;

        Rec.TestField(Rec."Item Code");


        DeliveryNoteLine.SetRange("Document No.", Rec."Document No.");
        if DeliveryNoteLine.FindLast() then
            Rec."Line No." := DeliveryNoteLine."Line No." + 10000
        else
            Rec."Line No." := 10000;
    end;
}