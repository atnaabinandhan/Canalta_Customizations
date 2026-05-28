page 50122 "Packing List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Packing List Table";
    PopulateAllFields = true;

    layout
    {
        area(Content)
        {
            repeater("Control")
            {
                // field("Warehouse Shipment No"; Rec."whse Shipment No") { ApplicationArea = all; }
                // field("Warehouse Shipment Line No."; Rec."whse Shipment Line No.") { ApplicationArea = all; }
                // field("Line No."; Rec."Line No.") { ApplicationArea = all; }
                field("Item No."; Rec."Item No.") { ApplicationArea = all; LookupPageId = "Item Card"; }
                field(Quantity; Rec.Quantity) { ApplicationArea = all; }
                field("Box No."; Rec."Box No.")
                {
                    Caption = 'Box No.';
                    ApplicationArea = all;
                }
                field("Packing Type"; Rec."Pallet/Box")
                {
                    Caption = 'Packing Item';
                    ApplicationArea = all;
                }
                field("Type of Plastic"; Rec."Type of Plastic")
                {
                    ApplicationArea = all;

                }
                field("Weight Of the PLastic"; Rec."Weight Of the PLastic")
                {
                    ApplicationArea = all;
                }
                field("Length in Mtr"; Rec."Length in Mtr") { ApplicationArea = all; }
                field("Width in Mtr"; Rec."Width in Mtr") { ApplicationArea = all; }
                field("Height in Mtr"; Rec."Height in Mtr") { ApplicationArea = all; }
                field("Net Weight in Kgs"; Rec."Net Weight in Kgs") { ApplicationArea = all; }
                field("Gross Weight in Kgs"; Rec."Gross Weight in Kgs") { ApplicationArea = all; }
                field("Packing Weight in Kgs"; Rec."Packing Weight in Kgs") { ApplicationArea = all; }
                field(Remarks; Rec.Remarks) { ApplicationArea = all; }
            }
        }

    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        RecWhseShipmentLine: Record "Warehouse Shipment Line";
        RecPackingList: Record "Packing List Table";
    begin

        if RecWhseShipmentLine.Get(rec."Whse Shipment No", rec."Whse Shipment Line No.") then;
        RecPackingList.SetRange("Whse Shipment No", rec."Whse Shipment No");
        RecPackingList.SetRange("Whse Shipment Line No.", rec."Whse Shipment Line No.");
        if RecPackingList.FindSet() then
            RecPackingList.CalcSums(Quantity);

        if RecWhseShipmentLine."Qty. to Ship" <> RecPackingList.Quantity then
            if not Confirm('The total quantity in packing list is different from the shipment line, are you sure to close the page?\ Actual Shipping Quantitty : %1', true, RecWhseShipmentLine."Qty. to Ship") then
                exit(false);
    end;
}