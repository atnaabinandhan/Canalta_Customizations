codeunit 50101 PackingListManagement
{
    procedure ClosePackingList(whseShipmentNo: Code[20]; whseShipmentLineNo: Integer)
    var
        whseShipmentQty: Decimal;
        PackingListQuantity: Decimal;
        whseShipmentLine: Record "Warehouse Shipment Line";
        PackingListLine: Record "Packing List Table";
    begin
        // Retrieve whse Shipment Qty to Ship

        Clear(whseShipmentQty);

        //Before Posting
        whseShipmentLine.Reset();
        whseShipmentLine.SetRange("No.", whseShipmentNo);
        whseShipmentLine.SetRange("Line No.", whseShipmentLineNo);
        if whseShipmentLine.FindSet() then begin
            whseShipmentQty := whseShipmentLine.Quantity;
        end;

        PackingListLine.Reset();
        PackingListLine.SetRange("Whse Shipment No", whseShipmentNo);
        PackingListLine.SetRange("Whse Shipment Line No.", whseShipmentLineNo);
        if PackingListLine.FindSet() then begin
            repeat
                PackingListQuantity += PackingListLine.Quantity;
            until PackingListLine.Next() = 0;
        end;

        // Compare whse Shipment Qty to Ship with Quantity in packing list
        if not (whseShipmentQty = PackingListQuantity) then begin
            Error('whse Shipment Quantity (%1) is not equal to Quantity in Packing List (%2)',
                  whseShipmentQty, PackingListQuantity);
        end;
        if PackingListQuantity = 0 then begin
            Error('Packing List not found for whse Shipment No. %1 and Line No. %2',
                             whseShipmentNo, whseShipmentLineNo);
        end;

    end;

    procedure whseShipmentHeaderActions(WhseShptNo: Code[20])
    var
        whseShipmentLine: Record "Warehouse Shipment Line";
        PackingListLine: Record "Packing List Table";
        Quantity: Decimal;
    begin
        // Iterate through each whse shipment line
        whseShipmentLine.RESET;
        whseShipmentLine.SETRANGE("No.", WhseShptNo);
        if whseShipmentLine.FINDSET then begin
            repeat
                // Check if packing list exists for the current whse shipment line
                PackingListLine.Reset();
                PackingListLine.SetRange("Whse Shipment No", whseShipmentLine."No.");
                PackingListLine.SetRange("Whse Shipment Line No.", whseShipmentLine."Line No.");
                if not PackingListLine.FindSet() then begin
                    repeat
                        //we get total Quantity in packing List
                        PackingListLine.CalcSums(Quantity);

                        // we compare the scenario and excecute
                        if not (PackingListLine.Quantity <> whseShipmentLine.Quantity) or (PackingListLine.Quantity = 0) then begin
                            Error('Packing list not created for whse Shipment No. %1, Line No. %2',
                                                     whseShipmentLine."No.", whseShipmentLine."Line No.");
                        end;
                    until PackingListLine.Next() = 0;
                end;
            until whseShipmentLine.NEXT = 0;
        end;
    end;

    procedure QuantityValidate(PackingListWhseShptNo: Code[20]; PackingListWhseShptLineNo: Integer)
    var
        whseShipmentLine: Record "Warehouse Shipment Line";
        PackingList: Record "Packing List Table";
        Quantity: Decimal;
    begin
        whseShipmentLine.Reset();
        whseShipmentLine.SetRange("No.", PackingListWhseShptNo);
        whseShipmentLine.SetRange("Line No.", PackingListWhseShptLineNo);
        if whseShipmentLine.FindSet() then begin
            repeat
                PackingList.Reset();
                PackingList.SetRange("Whse Shipment No", whseShipmentLine."No.");
                PackingList.SetRange("Whse Shipment Line No.", whseShipmentLine."Line No.");
                if PackingList.FindSet() then begin

                    repeat
                        PackingList.CalcSums(Quantity);

                        if Quantity > whseShipmentLine.Quantity then begin
                            Error('Total quantity in the packing list exceeds Quantity for whse Shipment No. %1, whse Shipment Line No. %2', whseShipmentLine."No.", whseShipmentLine."Line No.");
                        end;
                    until PackingList.Next() = 0;
                end;
            until whseShipmentLine.Next() = 0;
        end;
    end;


}


