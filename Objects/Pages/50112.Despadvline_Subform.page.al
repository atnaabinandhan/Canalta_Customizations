page 50112 "Despatch Advice Subform"
{
    PageType = ListPart;
    ApplicationArea = All;
    SourceTable = "Despatch Advice Lines";
    Caption = 'Lines';
    AutoSplitKey = true;
    //  DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Heat No."; Rec."Heat No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the heat number.';
                    trigger OnAssistEdit()
                    var
                        // ReleasedProdPage: page "AT Rel production order lines";
                        RecProdOrd: Record "Prod. Order Line";
                        RecProdOrd1: Record "Prod. Order Line";
                        RecPostDespatch: Record "Despatch Advice Lines";
                        RecSalesHDR: Record "Sales Header";
                        RecsalesLine: Record "Sales Line";
                        RecDespatchHDR: Record "Despatch Advice Header";
                        // TempprodOrdLine: Record "Prod. Order Line" temporary;
                        RecPourPlanLine: Record "Pour Plan Line";
                        RecpourPlanHdr: Record "Pour Plan Header";
                        RecIle: Record "Item Ledger Entry";
                        Pg_Ile: page "Item Ledger Entries";
                        RecILE_Temp: Record "Item Ledger Entry" temporary;
                        RecItem: Record Item;
                    begin
                        if RecDespatchHDR.Get(Rec."Document No.") then;
                        RecsalesLine.Reset();
                        RecsalesLine.SetRange("Bill-to Customer No.", RecDespatchHDR."Customer No.");
                        RecsalesLine.SetFilter("Outstanding Quantity", '>%1', 0);
                        if RecsalesLine.FindSet() then
                            RecItem.Reset();
                        if RecItem.get(RecsalesLine."No.") then;
                        repeat
                            RecProdOrd.Reset();
                            RecProdOrd.SetRange("Sales Order No.", RecsalesLine."Document No.");
                            RecProdOrd.SetRange("Sales Order Line No.", RecsalesLine."Line No.");
                            // RecProdOrd.SetRange(Status, RecProdOrd.Status::Finished);
                            if RecProdOrd.FindSet() then
                                repeat

                                    RecIle.Reset();
                                    RecIle.SetRange("Document No.", RecProdOrd."Prod. Order No.");
                                    RecIle.SetRange("Item No.", RecProdOrd."Item No.");
                                    RecIle.SetRange("Lot No.", RecProdOrd."Heat No.");
                                    RecIle.SetRange("Location Code", RecItem."Default Prod. Location Code");
                                    RecIle.setfilter("Remaining Quantity", '>%1', 0);
                                    if RecIle.FindSet() then
                                        repeat
                                            RecILE_Temp.Init();
                                            RecILE_Temp := RecIle;
                                            RecILE_Temp.Insert();
                                        until RecIle.Next() = 0;
                                until RecProdOrd.Next() = 0;
                        until RecsalesLine.Next() = 0;

                        RecILE_Temp.Reset();
                        if RecILE_Temp.FindSet() then
                            RecIle.Reset();
                        repeat
                            RecIle."Entry No." := recILE_Temp."Entry No.";
                            if RecIle.find('=') then
                                RecIle.Mark(true);
                        until RecILE_Temp.Next() = 0;

                        RecILE.MarkedOnly(true);
                        Pg_Ile.SetTableView(RecILE);
                        Pg_Ile.LookupMode(true);
                        if Pg_Ile.RunModal() = Action::LookupOK then begin
                            Pg_Ile.GetRecord(RecIle);

                            Rec.Validate("Heat No.", RecIle."Lot No.");
                            Rec.Validate("Prod. Ord No.", RecIle."Document No.");
                            // Rec."Prod. Ord Line No." := RecIle."Document Line No.";
                            Rec.Validate(Product, RecIle."Item No.");
                            Rec.Ready := RecIle."Remaining Quantity";
                            Rec.Validate("ILE Entry No.", RecIle."Entry No.");

                            RecProdOrd1.Reset();
                            RecProdOrd1.SetRange("Prod. Order No.", RecIle."Document No.");
                            RecProdOrd1.SetRange("Item No.", RecIle."Item No.");
                            RecProdOrd1.SetRange("Heat No.", RecIle."Lot No.");
                            // RecProdOrd1.SetRange("Line No.", RecIle."Document Line No.");
                            if RecProdOrd1.FindSet() then;

                            rec.Validate("Prod. Ord Line No.", RecProdOrd1."Line No.");

                            RecPourPlanLine.Reset();
                            RecPourPlanLine.SetRange("Document No.", rec."Heat No.");
                            RecPourPlanLine.SetRange("Sales Order No.", RecProdOrd1."Sales Order No.");
                            RecPourPlanLine.SetRange("Sales Order Line No.", RecProdOrd1."Sales Order Line No.");
                            if RecPourPlanLine.FindSet() then begin
                                RecPourPlanLine.CalcFields("Planned Quantity");
                                if RecpourPlanHdr.Get(RecPourPlanLine."Document No.") then
                                    rec.Validate(Grade, RecpourPlanHdr.Grade);
                                Rec.Pour := RecPourPlanLine."Planned Quantity"
                            end;

                            RecPostDespatch.Reset();
                            RecPostDespatch.SetRange("Prod. Ord No.", Rec."Prod. Ord No.");
                            RecPostDespatch.SetRange("Prod. Ord Line No.", Rec."Prod. Ord Line No.");
                            RecPostDespatch.SetRange(posted, false);
                            if RecPostDespatch.FindSet() then begin
                                RecPostDespatch.CalcSums(Ready);
                                RecPostDespatch.CalcSums(Rejection);
                            end;

                            // Rec."O.A.Baln" := Rec.Pour - (RecPostDespatch.Ready + RecPostDespatch.Rejection); new logic 
                            Rec."O.A.Baln" := RecsalesLine."Outstanding Quantity" - (RecPostDespatch.Ready + RecPostDespatch.Rejection);
                            RecsalesLine.Reset();
                            RecsalesLine.SetRange("Document No.", RecProdOrd1."Sales Order No.");
                            RecsalesLine.SetRange("Line No.", RecProdOrd1."Sales Order Line No.");
                            if RecsalesLine.FindSet() then begin
                                if RecSalesHDR.get(RecsalesLine."Document Type", RecsalesLine."Document No.") then begin
                                    Rec.validate("O.A No.", RecSalesHDR."External Document No.");
                                end;
                                Rec.Validate("O.A Sl", RecsalesLine."PO S.No.");
                            end;
                            rec.Validate("Sales Order No.", RecsalesLine."Document No.");
                            rec.Validate("Sales Order Line No.", RecsalesLine."Line No.");

                            SwapsalesordCheck(rec);


                            //    Rec.Modify();
                            // end;
                        end;
                    end;

                }
                field(Product; Rec.Product)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the product code.';
                    Editable = false;
                }
                field(Grade; Rec.Grade)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the grade.';
                }

                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies remarks.';
                }
                // field(SPL; Rec.SPL)
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies SPL.';
                // }
                field(Pour; Rec.Pour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the pour quantity.';
                }
                field(Rejection; Rec.Rejection)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the rejection quantity.';
                }
                field(Despatched; Rec.Despatched)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the despatched quantity.';
                }
                field(Ready; Rec.Ready)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ready quantity.';
                }
                field("O.A.Baln"; Rec."O.A.Baln")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the O.A balance.';
                }
                field("Desp wt.kg"; Rec."Desp wt.kg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the despatch weight in kg.';
                }
                field("O.A No"; Rec."O.A No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the O.A number.';
                }
                field("O.A Sl"; Rec."O.A Sl")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the O.A serial number.';
                }
                // field(Spl; Rec.Spl)
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the special code.';
                // }
                field(Proforma; Rec.Proforma)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the proforma.';
                }
                field("Pro Bal"; Rec."Pro Bal")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the proforma balance.';
                }
                field("LC No"; Rec."LC No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the LC number.';
                }
            }

        }


    }
    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Document Type" := Rec."Document Type"::"Despatch Advice";
    end;

    local procedure SwapsalesordCheck(var DespatchLine: Record "Despatch Advice Lines");

    var
        RecSwapedOrder: Record "AT Sales Oder Swap";
        RecSwapedOrder1: Record "AT Sales Oder Swap" temporary;
        recswapedOrder2: Record "AT Sales Oder Swap" temporary;
        Pg_SwapedOrder: page "AT Sales Ord Swap Records";
    begin
        RecSwapedOrder.Reset();
        RecSwapedOrder.SetRange("Swaping Sales Order", DespatchLine."Sales Order No.");
        RecSwapedOrder.SetRange("Swaping Sales Line No.", DespatchLine."Sales Order Line No.");
        RecSwapedOrder.SetRange(Swaped, false);
        if RecSwapedOrder.FindSet() then begin
            repeat
                // RecSwapedOrder1."Sr No." := RecSwapedOrder."Sr No.";
                // if RecSwapedOrder1.find('=') then begin
                //     // RecSwapedOrder1.Mark(true);
                RecSwapedOrder1 := RecSwapedOrder;
                RecSwapedOrder1.Insert();
            // end;

            until RecSwapedOrder.Next() = 0;
            // RecSwapedOrder1.MarkedOnly(true);
        end;

        RecSwapedOrder.Reset();
        RecSwapedOrder.SetRange("Planned Sales Order", DespatchLine."Sales Order No.");
        RecSwapedOrder.SetRange("Planned Sales order Line No.", DespatchLine."Sales Order Line No.");
        RecSwapedOrder.SetRange("Reverse Swaped", false);
        if RecSwapedOrder.FindSet() then begin
            repeat
                // RecSwapedOrder2."Sr No." := RecSwapedOrder."Sr No.";
                // if recswapedOrder2.find('=') then
                //     recswapedOrder2.Mark(true);

                RecSwapedOrder2 := RecSwapedOrder;
                RecSwapedOrder2.Insert();
            until recswapedOrder2.Next() = 0;
            // recswapedOrder2.MarkedOnly(true);
        end;

        if RecSwapedOrder1.FindSet() then;
        if recswapedOrder2.FindSet() then;

        if RecSwapedOrder1.Count > 0 then begin
            if Confirm('There are swap records available for this sales order line.\ Do you want to Continue as Swap order?') then begin
                Pg_SwapedOrder.LookupMode := true;
                Pg_SwapedOrder.SetTableView(RecSwapedOrder1);
                if Action::LookupOK = Pg_SwapedOrder.RunModal() then begin
                    Pg_SwapedOrder.GetRecord(RecSwapedOrder1);
                    DespatchLine.Validate("Swaped Order No.", RecSwapedOrder1."Planned Sales Order");
                    DespatchLine.Validate("Swaped Order Line No.", RecSwapedOrder1."Planned Sales order Line No.");
                    DespatchLine.Validate("Swaped Line", true);
                    DespatchLine.Validate("Swap Balance Qty", RecSwapedOrder1."Planned Quantity" - RecSwapedOrder1."Swapped Qty");
                end else if recswapedOrder2.Count > 0 then begin
                    if Confirm('There are reverse swap records available for this sales order line.\ Do you want to Continue as revrsal Swap order?') then begin
                        Pg_SwapedOrder.LookupMode := true;
                        Pg_SwapedOrder.SetTableView(recswapedOrder2);
                        if Action::LookupOK = Pg_SwapedOrder.RunModal() then begin
                            Pg_SwapedOrder.GetRecord(recswapedOrder2);
                            DespatchLine.Validate("Reversal Order No.", recswapedOrder2."Swaping Sales Order");
                            DespatchLine.Validate("Reversal Order Line No.", recswapedOrder2."Swaping Sales Line No.");
                            DespatchLine.Validate("Reversal Swap", true);
                            DespatchLine.Validate("Swap Balance Qty", recswapedOrder2."Planned Quantity" - recswapedOrder2."Reverse Swapped Qty");
                        end;
                    end;
                end;
            end else if recswapedOrder2.Count > 0 then begin
                if Confirm('There are reverse swap records available for this sales order line.\ Do you want to Continue as revrsal Swap order?') then begin
                    Pg_SwapedOrder.LookupMode := true;
                    Pg_SwapedOrder.SetTableView(recswapedOrder2);
                    if Action::LookupOK = Pg_SwapedOrder.RunModal() then begin
                        Pg_SwapedOrder.GetRecord(recswapedOrder2);
                        DespatchLine.Validate("Reversal Order No.", recswapedOrder2."Swaping Sales Order");
                        DespatchLine.Validate("Reversal Order Line No.", recswapedOrder2."Swaping Sales Line No.");
                        DespatchLine.Validate("Reversal Swap", true);
                        DespatchLine.Validate("Swap Balance Qty", recswapedOrder2."Planned Quantity" - recswapedOrder2."Reverse Swapped Qty");
                    end;
                end;
            end;
        end else if recswapedOrder2.Count > 0 then begin
            if Confirm('There are reverse swap records available for this sales order line.\ Do you want to Continue as revrsal Swap order?') then begin
                Pg_SwapedOrder.LookupMode := true;
                Pg_SwapedOrder.SetTableView(recswapedOrder2);
                if Action::LookupOK = Pg_SwapedOrder.RunModal() then begin
                    Pg_SwapedOrder.GetRecord(recswapedOrder2);
                    DespatchLine.Validate("Reversal Order No.", recswapedOrder2."Swaping Sales Order");
                    DespatchLine.Validate("Reversal Order Line No.", recswapedOrder2."Swaping Sales Line No.");
                    DespatchLine.Validate("Reversal Swap", true);
                    DespatchLine.Validate("Swap Balance Qty", recswapedOrder2."Planned Quantity" - recswapedOrder2."Reverse Swapped Qty");
                end;
            end;
        end;
    end;



    var
        V_post: Boolean;
        V_unpost: Boolean;
}