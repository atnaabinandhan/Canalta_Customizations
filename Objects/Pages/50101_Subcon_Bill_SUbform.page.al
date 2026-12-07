page 50101 "Subcontracting Bill Subform"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "Subcontracting Bill Line";


    layout
    {
        area(content)
        {
            repeater(Lines)
            {

                field("Product Code"; Rec."Product Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the product code.';

                    trigger OnValidate()
                    var
                        RecSubcon: Record "Subcontracting Bill Line";
                    begin
                        RecSubcon.SetRange("Entry No.", Rec."Entry No.");
                        RecSubcon.SetRange(Posted, true);
                        if RecSubcon.FindSet() then
                            Error('Subcontracting Bill has already prossed for the entry Posted Document No.: %1, Line No.: %2', RecSubcon."Document No.", RecSubcon."Line No.");
                    end;

                    trigger OnAssistEdit()
                    var
                        RecCapacityLedger: Record "Capacity Ledger Entry";
                        PG_Capacity_Ledger: Page "Capacity Ledger Entries";
                        RecSubconBillHDR: Record "Subcontracting Bill Header";
                        RecItemDrawing: Record "Item Drawing";
                        RecProdOrder: Record "Prod. Order Line";
                        RecPostedSubconLine: Record "Subcontracting Bill Line";
                        RecItem: Record Item;
                        RecPourPlan: Record "Pour Plan Header";
                        Recsalesline: Record "Sales Line";
                        RecSalesHeader: Record "Sales Header";
                        LineNo: Integer;
                        RecSubcon: Record "Subcontracting Bill Line";
                    begin
                        if RecSubconBillHDR.Get(Rec."Document No.") then;
                        RecCapacityLedger.Reset();
                        if RecSubconBillHDR.Process <> '' then
                            RecCapacityLedger.SetRange("No.", RecSubconBillHDR.Process);
                        if (RecSubconBillHDR."Start Date" <> 0D) and (RecSubconBillHDR."End Date" <> 0D) then begin
                            RecCapacityLedger.SetFilter("Posting Date", '>=%1&<=%2', RecSubconBillHDR."Start Date", RecSubconBillHDR."End Date");

                        end else begin
                            if RecSubconBillHDR."Start Date" <> 0D then
                                RecCapacityLedger.SetFilter("Posting Date", '>=%1', RecSubconBillHDR."Start Date");
                            if RecSubconBillHDR."End Date" <> 0D then
                                RecCapacityLedger.SetFilter("Posting Date", '<=%1', RecSubconBillHDR."End Date");
                        end;
                        RecCapacityLedger.SetRange("Special Req. Vendor No.", RecSubconBillHDR.Contractor);
                        if RecCapacityLedger.FindSet() then begin
                            PG_Capacity_Ledger.SetTableView(RecCapacityLedger);
                            PG_Capacity_Ledger.LookupMode(true);

                            if PG_Capacity_Ledger.RunModal() = Action::LookupOK then begin
                                RecSubcon.Reset();
                                RecSubcon.SetRange("Entry No.", RecCapacityLedger."Entry No.");
                                RecSubcon.SetRange(Posted, true);
                                if RecSubcon.FindSet() then
                                    Error('Subcontracting Bill has already prossed for the entry. Posted Document No.: %1, Line No.: %2', RecSubcon."Document No.", RecSubcon."Line No.");

                                if Rec."Line No." = 0 then begin
                                    RecPostedSubconLine.Reset();
                                    RecPostedSubconLine.SetRange(Posted, false);
                                    RecPostedSubconLine.SetRange("Document No.", Rec."Document No.");
                                    if RecPostedSubconLine.FindLast() then
                                        LineNo := RecPostedSubconLine."Line No." + 10000
                                    else
                                        LineNo := 10000;
                                    Rec."Line No." := LineNo;
                                end else begin
                                    rec."Send QTY" := 0;
                                    rec."Percentage %" := 0;
                                    rec."Total Wt" := 0;
                                    rec.Remarks := '';
                                end;


                                RecItemDrawing.Reset();
                                RecItemDrawing.SetRange(Active, true);
                                RecItemDrawing.SetRange("Item No.", RecCapacityLedger."Item No.");
                                if RecItemDrawing.FindSet() then;

                                PG_Capacity_Ledger.GetRecord(RecCapacityLedger);
                                Rec."Product Code" := RecCapacityLedger."Item No.";
                                Rec."Product Name" := RecCapacityLedger.Description;
                                Rec."Unit Weight" := RecItemDrawing."Cast Weight (KG)";

                                RecProdOrder.Reset();
                                RecProdOrder.SetRange("Prod. Order No.", RecCapacityLedger."Order No.");
                                RecProdOrder.SetRange("Line No.", RecCapacityLedger."Order Line No.");
                                if RecProdOrder.FindSet() then begin
                                    Rec."Pour QTY" := RecProdOrder."Finished Quantity";

                                    Recsalesline.Reset();
                                    Recsalesline.SetRange("Document No.", RecProdOrder."Sales Order No.");
                                    Recsalesline.SetRange("Line No.", RecProdOrder."Sales Order Line No.");
                                    if Recsalesline.FindSet() then begin
                                        Rec."SL No." := Recsalesline."PO S.No.";

                                        if RecSalesHeader.Get(Recsalesline."Document Type", Recsalesline."Document No.") then
                                            Rec."PO No." := RecSalesHeader."External Document No.";
                                    end;
                                end;

                                RecPostedSubconLine.Reset();
                                RecPostedSubconLine.SetRange(Posted, true);
                                RecPostedSubconLine.SetRange("Prod. Ord No.", RecCapacityLedger."Order No.");
                                RecPostedSubconLine.SetRange("Prod. Ord Line No.", RecCapacityLedger."Order Line No.");
                                RecPostedSubconLine.SetRange("Entry No.", RecCapacityLedger."Entry No.");
                                if RecPostedSubconLine.FindSet() then
                                    RecPostedSubconLine.CalcSums("Send QTY");

                                Rec."Balance QTY" := Rec."Pour QTY" - RecPostedSubconLine."Send QTY";
                                Rec."Heat No." := RecProdOrder."Heat No.";
                                Rec."Prod. Ord No." := RecCapacityLedger."Order No.";
                                Rec."Prod. Ord Line No." := RecCapacityLedger."Order Line No.";
                                Rec."Entry No." := RecCapacityLedger."Entry No.";

                                if RecItem.get(Rec."Product Code") then
                                    Rec.Grade := RecItem."Grade";

                                if RecPourPlan.get(rec."Heat No.") then
                                    Rec."Pour Date" := RecPourPlan."Plan Date";

                                RecPostedSubconLine.Reset();
                                RecPostedSubconLine.SetRange(Posted, false);
                                RecPostedSubconLine.SetRange("Document No.", Rec."Document No.");
                                RecPostedSubconLine.SetRange("Prod. Ord No.", RecProdOrder."Prod. Order No.");
                                RecPostedSubconLine.SetRange("Prod. Ord Line No.", RecProdOrder."Line No.");
                                RecPostedSubconLine.SetRange("Entry No.", Rec."Entry No.");
                                RecPostedSubconLine.SetFilter("Line No.", '<>%1', Rec."Line No.");
                                if RecPostedSubconLine.FindSet() then
                                    Error('This Prod. Order Line is already added in unposted Subcontracting Bill Lines.');

                                if LineNo <> 0 then
                                    Rec.Insert()
                                else
                                    Rec.Modify();
                            end;
                        end else begin
                            PG_Capacity_Ledger.SetTableView(RecCapacityLedger);
                            PG_Capacity_Ledger.LookupMode(true);
                            PG_Capacity_Ledger.RunModal();
                        end;
                    end;
                }
                field("Product Name"; Rec."Product Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the product name.';
                    Editable = false;
                }
                field("PO No."; Rec."PO No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the purchase order number.';
                    Editable = false;
                }
                field("SL No."; Rec."SL No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the serial number.';
                }
                field("Pour QTY"; Rec."Pour QTY")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the pour quantity.';
                    Editable = false;
                }
                field("Balance QTY"; Rec."Balance QTY")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the balance quantity.';
                    Style = Attention;
                    StyleExpr = Rec."Balance QTY" < 0;
                    Editable = false;
                }
                field("Send QTY"; Rec."Send QTY")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the send quantity.';
                }
                field("Unit Weight"; Rec."Unit Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit weight.';
                    Editable = false;
                }
                field("Total Wt"; Rec."Total Wt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total weight.';
                    Editable = false;
                }
                field("Percentage %"; Rec."Percentage %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the percentage.';
                }
                field(Rate; Rec.Rate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the rate.';
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies remarks.';
                }
            }
        }
    }
}