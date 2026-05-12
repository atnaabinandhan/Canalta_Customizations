pageextension 50103 "Whse Ship Hdr Ext" extends "Warehouse Shipment"

{
    layout
    {
        addlast(General)
        {
            group(Parameters)
            {
                Caption = 'Shipment Parameters';

                field("Pre Carriage By"; Rec."AT_Pre Carriage By")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the mode of pre-carriage transport.';
                }
                field("Place of Receipt"; Rec."AT_Place of Receipt")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the place of receipt by pre-carrier.';
                }
                field("Vessel/Flight No."; Rec."AT_Vessel/Flight No.")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the vessel or flight number.';
                }
                field("Port of Loading"; Rec."AT_Port of Loading")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the port of loading.';
                }
                field("Port of Discharge"; Rec."AT_Port of Discharge")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the port of discharge.';
                }
                field("Final Destination"; Rec."AT_Final Destination")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the final destination.';
                }


                field("Marks & No."; Rec."AT_Marks & No.")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the marks and numbers on the shipment.';
                }
                field("Container No."; Rec."AT_Container No.")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the container number.';
                }
                field("Consignee Short Address"; Rec."AT_Consignee Short Address")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the consignee short address.';
                    MultiLine = true;
                }


                field("Custom Invoice Date"; Rec."AT_Custom Invoice Date")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the custom invoice date.';
                }
                field("Custom Invoice No."; Rec."AT_Custom Invoice No.")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the custom invoice number.';
                }


                field("Bank"; Rec."AT_Bank")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the bank account code.';
                }
                field("Currency Exchange Rate"; Rec."AT_Currency Exchange Rate")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the currency exchange rate.';
                }
                group("Additional Information")
                {
                    Caption = 'Additional Information';

                    field("Remarks"; Rec."AT_Remarks")
                    {
                        ApplicationArea = Warehouse;
                        ToolTip = 'Specifies remarks for the shipment.';
                        MultiLine = true;
                    }
                    field("Other Comments"; Rec."AT_Other Comments")
                    {
                        ApplicationArea = Warehouse;
                        ToolTip = 'Specifies other comments for the shipment.';
                        MultiLine = true;
                    }
                }
            }
        }
    }

    actions
    {
        // modify("Get Source Documents_Promoted")
        // {
        //     Visible = false;
        // }
        // modify("Get Source Documents")
        // {
        //     Visible = false;
        // }

        // addfirst(Category_Prepare)
        // {
        //     actionref("GetSource Documents"; "AT Get Source Documents")
        //     {
        //         Visible = true;
        //     }
        // }
        // addfirst(processing)
        // {
        //     action("AT Get Source Documents")
        //     {
        //         Caption = 'Get Source Documents';
        //         ToolTip = 'Get source documents for the shipment.';
        //         Image = GetSourceDoc;
        //         ApplicationArea = all;

        //         trigger OnAction()
        //         var
        //             RecDespatch: Record "Despatch Advice Header";
        //             DespatchList: Page "Posted Despatch Advice List";
        //             RecPostWhseShipLine: Record "Posted Whse. Shipment Line";
        //             recwhseshipline: Record "Warehouse Shipment Line";
        //             RecwhseLine: Record "Warehouse Shipment Line" temporary;
        //             RecDespatchLine: Record "Despatch Advice Lines" temporary;
        //             RecDespatchadvLine: Record "Despatch Advice Lines";
        //         begin
        //             RecDespatch.FindSet();
        //             DespatchList.SetTableView(RecDespatch);
        //             DespatchList.LookupMode(true);
        //             if DespatchList.RunModal() = Action::LookupOK then begin
        //                 DespatchList.SetSelectionFilter(RecDespatch);
        //                 repeat
        //                     RecDespatchadvLine.Reset();
        //                     RecDespatchadvLine.SetRange("Document No.", RecDespatch."No.");
        //                     RecDespatchadvLine.SetFilter(Product, '<>%1', '');
        //                     if RecDespatchadvLine.FindSet() then begin
        //                         repeat
        //                             recwhseshipline.Reset();
        //                             recwhseshipline.SetRange("Source No.", RecDespatchadvLine."Document No.");
        //                             recwhseshipline.SetRange("Source Line No.", RecDespatchadvLine."Line No.");
        //                             if recwhseshipline.FindSet() then begin
        //                                 RecwhseLine.Init();
        //                                 RecwhseLine := recwhseshipline;
        //                                 RecwhseLine.Insert();
        //                             end else begin
        //                                 RecDespatchLine.Init();
        //                                 RecDespatchLine := RecDespatchadvLine;
        //                                 RecDespatchLine.Insert();
        //                             end;

        //                         until RecDespatchadvLine.Next() = 0;
        //                     end;
        //                 until RecDespatch.Next() = 0;

        //                 RecDespatchLine.Reset();
        //                 if RecDespatchLine.FindSet() then;

        //                 RecwhseLine.Reset();
        //                 if RecwhseLine.FindSet() then;



        //                 // Message('count %1', RecwhseLine.Count());
        //                 if RecDespatchLine.Count() > 0 then
        //                     whseinsert(RecDespatchLine)
        //                 else
        //                     CheckingDublicates(RecwhseLine);
        //             end;
        //         end;
        // }
        // }
    }


    local procedure "CheckingDublicates"(var RecwhseLine: Record "Warehouse Shipment Line")
    var
        PG_WhaseshipList: page "Whse. Shipment Lines";
        RecWhseshipLine: Record "Warehouse Shipment Line";
    begin
        repeat
            RecWhseshipLine."No." := RecwhseLine."No.";
            RecWhseshipLine."Line No." := RecwhseLine."Line No.";
            if RecWhseshipLine.Find('=') then
                RecWhseshipLine.Mark(true)
        until RecwhseLine.Next() = 0;

        RecWhseshipLine.MarkedOnly(true);
        if Confirm('No Warehouse lines updated, because of existing open shipment lines with same source document lines. Do you want to continue to show lines') then begin
            PG_WhaseshipList.SetTableView(RecWhseshipLine);
            PG_WhaseshipList.LookupMode(true);
            PG_WhaseshipList.Run();
        end;
    end;

    local procedure whseinsert(var RecDespatchadvLine: Record "Despatch Advice Lines")
    var
        RecProdOrdLine: Record "Prod. Order Line";
        RecSalesLine: Record "Sales Line";
        RecWhaseShipmentLine: Record "Warehouse Shipment Line";
        LineNo: Integer;

    begin
        repeat
            RecWhaseShipmentLine.Reset();
            RecWhaseShipmentLine.SetRange("No.", Rec."No.");
            if RecWhaseShipmentLine.FindLast() then
                LineNo := RecWhaseShipmentLine."Line No." + 10000
            else
                LineNo := 10000;

            RecProdOrdLine.Reset();
            RecProdOrdLine.SetRange("Prod. Order No.", RecDespatchadvLine."Prod. Ord No.");
            if RecProdOrdLine.FindSet() then begin
                RecSalesLine.Reset();
                RecSalesLine.SetRange("Document No.", RecProdOrdLine."Sales Order No.");
                RecSalesLine.SetRange("Line No.", RecProdOrdLine."Sales Order Line No.");
                if RecSalesLine.FindSet() then;
            end;

            RecWhaseShipmentLine.Init();
            RecWhaseShipmentLine.Validate("No.", Rec."No.");
            RecWhaseShipmentLine.Validate("Line No.", LineNo);
            RecWhaseShipmentLine.Validate("Item No.", RecDespatchadvLine.Product);
            RecWhaseShipmentLine.Validate(Description, RecSalesLine.Description);
            RecWhaseShipmentLine.Validate("Source Document", RecWhaseShipmentLine."Source Document"::"Despatch Advice");
            RecWhaseShipmentLine.Validate("Source No.", RecDespatchadvLine."Document No.");
            RecWhaseShipmentLine.Validate("Source Line No.", RecDespatchadvLine."Line No.");
            RecWhaseShipmentLine.Validate("Source Type", RecDespatchadvLine.RecordId.TableNo);
            RecWhaseShipmentLine.Quantity := RecDespatchadvLine."Ready";
            RecWhaseShipmentLine."Qty. (Base)" := RecDespatchadvLine.Ready;
            RecWhaseShipmentLine."Qty. Outstanding" := RecSalesLine."Outstanding Quantity";
            RecWhaseShipmentLine."Qty. Outstanding (Base)" := RecSalesLine."Outstanding Qty. (Base)";
            RecWhaseShipmentLine."Qty. per Unit of Measure" := RecSalesLine."Qty. per Unit of Measure";
            RecWhaseShipmentLine."Qty. Rounding Precision" := RecSalesLine."Qty. Rounding Precision";
            RecWhaseShipmentLine."Qty. Rounding Precision (Base)" := RecSalesLine."Qty. Rounding Precision (Base)";
            RecWhaseShipmentLine."Qty. Shipped" := RecSalesLine."Quantity Shipped";
            RecWhaseShipmentLine."Qty. Shipped (Base)" := RecSalesLine."Qty. Shipped (Base)";
            RecWhaseShipmentLine."Qty. to Ship" := RecDespatchadvLine."Ready";
            RecWhaseShipmentLine."Qty. to Ship (Base)" := RecDespatchadvLine."Ready";
            RecWhaseShipmentLine.Validate(Grade, RecDespatchadvLine.Grade);
            RecWhaseShipmentLine.Validate("Drawing No.", RecSalesLine."Drawing No.");
            RecWhaseShipmentLine.Validate("Cast Weight (KG)", RecSalesLine."Cast Weight (KG)");
            RecWhaseShipmentLine.Validate("Location Code", RecSalesLine."Location Code");
            RecWhaseShipmentLine.Validate("Drawing No. / Rev. No.", RecSalesLine."Drawing No. / Rev. No.");
            RecWhaseShipmentLine.Validate("Drawing Revision No.", RecSalesLine."Drawing Revision No.");
            RecWhaseShipmentLine.Validate("Unit of Measure Code", RecProdOrdLine."Unit of Measure Code");
            RecWhaseShipmentLine.Validate("Liquid Weight (KG)", RecSalesLine."Liquid Weight (KG)");
            RecWhaseShipmentLine.Validate("Pattern Area", RecSalesLine."Pattern Area");
            RecWhaseShipmentLine.Validate("Pattern Part No.", RecSalesLine."Pattern Part No.");
            RecWhaseShipmentLine.Validate("Pattern Revision No.", RecSalesLine."Pattern Revision No.");
            RecWhaseShipmentLine.Validate("PO S.No.", RecSalesLine."PO S.No.");
            RecWhaseShipmentLine.Validate("Shipment Date", RecSalesLine."Shipment Date");
            RecWhaseShipmentLine.Insert();
            LineNo += 10000;
        until RecDespatchadvLine.Next() = 0;
    end;

}
