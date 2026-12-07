page 50130 "Inward Delivery Note Lines"
{
    PageType = ListPart;
    SourceTable = "Delivery Note Line";
    Caption = 'Inward Delivery Note Lines';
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
                    Editable = false;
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
                    Editable = false;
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
                    Visible = false;
                }

                field("Receivable Qty"; Rec."Receivable Qty")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        if Rec."Receivable Qty" < 0 then
                            Error('Quantity Should not be negative');

                        if Rec."Receivable Qty" > Rec."Available QTY" then
                            Error('Receivable Quantity Should not be more than %1 Quantity', rec."Available QTY");
                    end;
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

    begin
        Rec.TestField(Rec."Item Code");
    end;
}