pageextension 50116 "AT Inward Gate Entry" extends "Inward Gate Entry SubForm"
{
    layout
    {
        modify("Source No.")
        {
            trigger OnLookup(var Text: Text): Boolean
            var
                SalesShipHeader: Record "Sales Shipment Header";
                GateEntryHeader: Record "Gate Entry Header";
                SalesHeader: Record "Sales Header";
                ReturnShipHeader: Record "Return Shipment Header";
                TransShptHeader: Record "Transfer Shipment Header";
                PurchHeader: Record "Purchase Header";
                PurchLine: Record "Purchase Line";
                TransHeader: Record "Transfer Header";
                RecPurchHDR: Record "Purchase Header";

            begin
                GateEntryHeader.Get(Rec."Entry Type", rec."Gate Entry No.");
                case rec."Source Type" of
                    rec."Source Type"::"Sales Shipment":
                        begin
                            SalesShipHeader.Reset();
                            SalesShipHeader.FilterGroup(2);
                            SalesShipHeader.SetRange("Location Code", GateEntryHeader."Location Code");
                            SalesShipHeader.FilterGroup(0);
                            if Page.RunModal(0, SalesShipHeader) = Action::LookupOK then
                                rec.Validate("Source No.", SalesShipHeader."No.");
                        end;
                    Rec."Source Type"::"Sales Return Order":
                        begin
                            SalesHeader.Reset();
                            SalesHeader.FilterGroup(2);
                            SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::"Return Order");
                            SalesHeader.SetRange("Location Code", GateEntryHeader."Location Code");
                            SalesHeader.FilterGroup(0);
                            if Page.RunModal(0, SalesHeader) = Action::LookupOK then
                                Rec.Validate("Source No.", SalesHeader."No.");
                        end;
                    Rec."Source Type"::"Purchase Order":
                        begin
                            PurchHeader.Reset();
                            PurchHeader.FilterGroup(2);
                            PurchHeader.SetRange("Document Type", PurchHeader."Document Type"::Order);
                            PurchHeader.SetRange("Location Code", GateEntryHeader."Location Code");
                            PurchHeader.SetRange(Status, SalesHeader.Status::Released);
                            PurchHeader.FilterGroup(0);
                            if PurchHeader.FindSet() then begin
                                repeat
                                    PurchLine.SetRange("Document Type", PurchHeader."Document Type");
                                    PurchLine.SetRange("Document No.", PurchHeader."No.");
                                    PurchLine.SetFilter("Outstanding Quantity", '<>%1', 0);
                                    if PurchLine.FindSet() then begin
                                        RecPurchHDR."Document Type" := PurchHeader."Document Type";
                                        RecPurchHDR."No." := PurchHeader."No.";
                                        if RecPurchHDR.Find() then
                                            RecPurchHDR.Mark(true);
                                    end;
                                until PurchHeader.Next() = 0;
                            end;
                            RecPurchHDR.MarkedOnly(true);

                            if Page.RunModal(0, RecPurchHDR) = Action::LookupOK then
                                Rec.Validate("Source No.", RecPurchHDR."No.");
                        end;
                    rec."Source Type"::"Purchase Return Shipment":
                        begin
                            ReturnShipHeader.Reset();
                            ReturnShipHeader.FilterGroup(2);
                            ReturnShipHeader.SetRange("Location Code", GateEntryHeader."Location Code");
                            ReturnShipHeader.FilterGroup(0);
                            if Page.RunModal(0, ReturnShipHeader) = Action::LookupOK then
                                Rec.Validate("Source No.", ReturnShipHeader."No.");
                        end;
                    Rec."Source Type"::"Transfer Receipt":
                        begin
                            TransHeader.Reset();
                            TransHeader.FilterGroup(2);
                            TransHeader.SetRange("Transfer-to Code", GateEntryHeader."Location Code");
                            TransHeader.FilterGroup(0);
                            if Page.RunModal(0, TransHeader) = Action::LookupOK then
                                rec.Validate("Source No.", TransHeader."No.");
                        end;
                    Rec."Source Type"::"Transfer Shipment":
                        begin
                            TransShptHeader.Reset();
                            TransShptHeader.FilterGroup(2);
                            TransShptHeader.SetRange("Transfer-from Code", GateEntryHeader."Location Code");
                            TransShptHeader.FilterGroup(0);
                            if Page.RunModal(0, TransShptHeader) = Action::LookupOK then
                                Rec.Validate("Source No.", TransShptHeader."No.");
                        end
                end;
            end;
        }
    }


}