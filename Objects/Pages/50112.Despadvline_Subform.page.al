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

                    begin
                        if RecDespatchHDR.Get(Rec."Document No.") then;
                        RecsalesLine.Reset();
                        RecsalesLine.SetRange("Bill-to Customer No.", RecDespatchHDR."Customer No.");
                        if RecsalesLine.FindSet() then
                            repeat
                                RecProdOrd.Reset();
                                RecProdOrd.SetRange("Sales Order No.", RecsalesLine."Document No.");
                                RecProdOrd.SetRange("Sales Order Line No.", RecsalesLine."Line No.");
                                RecProdOrd.SetRange(Status, RecProdOrd.Status::Finished);
                                if RecProdOrd.FindSet() then
                                    repeat
                                        // TempprodOrdLine.Init();
                                        // TempprodOrdLine := RecProdOrd;
                                        // TempprodOrdLine.Insert();
                                        RecIle.Reset();
                                        RecIle.SetRange("Entry Type", RecIle."Entry Type"::Output);
                                        RecIle.SetRange("Order Type", RecIle."Order Type"::Production);
                                        RecIle.SetRange("Document No.", RecProdOrd."Prod. Order No.");
                                        // RecIle.SetRange("Document Line No.", RecProdOrd."Line No.");
                                        RecIle.SetRange("Item No.", RecProdOrd."Item No.");
                                        RecIle.SetRange("Lot No.", RecProdOrd."Heat No.");
                                        RecIle.setfilter("Remaining Quantity", '>%1', 0);
                                        if RecIle.FindSet() then
                                            repeat
                                                RecILE_Temp.Init();
                                                RecILE_Temp := RecIle;
                                                RecILE_Temp.Insert();
                                            until RecIle.Next() = 0;
                                    until RecProdOrd.Next() = 0;
                            until RecsalesLine.Next() = 0;


                        // RecProdOrd.reset();
                        // TempprodOrdLine.Reset();
                        // if TempprodOrdLine.FindSet() then
                        //     repeat
                        //         // RecProdOrd.SetRange("Prod. Order No.", TempprodOrdLine."Prod. Order No.");
                        //         // if RecProdOrd.FindSet() then
                        //         //     RecProdOrd.Mark(true);
                        //         RecProdOrd."Prod. Order No." := TempprodOrdLine."Prod. Order No.";
                        //         if RecProdOrd.Find('=') then
                        //             RecProdOrd.Mark(true);
                        //     until TempprodOrdLine.Next() = 0;
                        // RecProdOrd.MarkedOnly(true);

                        // TempprodOrdLine.Reset();
                        // if TempprodOrdLine.FindSet() then;



                        // ReleasedProdPage.SetTableView(RecProdOrd);
                        // ReleasedProdPage.LookupMode(true);


                        // if ReleasedProdPage.RunModal() = Action::LookupOK then begin
                        //     ReleasedProdPage.GetRecord(RecProdOrd1);

                        // RecsalesLine.Reset();
                        // RecsalesLine.SetRange("Docu);

                        // RecIle.Reset();
                        // // RecIle.SetRange("Lot No.", Rec."Heat No.");
                        // RecIle.SetRange("Entry Type", RecIle."Entry Type"::Output);
                        // RecIle.SetRange("Order Type", RecIle."Order Type"::Production);
                        // if RecIle.FindSet() then begin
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

                            Rec."Heat No." := RecIle."Lot No.";
                            Rec."Prod. Ord No." := RecIle."Document No.";
                            // Rec."Prod. Ord Line No." := RecIle."Document Line No.";
                            Rec.Product := RecIle."Item No.";
                            Rec.Ready := RecIle."Remaining Quantity";

                            RecProdOrd1.Reset();
                            RecProdOrd1.SetRange("Prod. Order No.", RecIle."Document No.");
                            RecProdOrd1.SetRange("Item No.", RecIle."Item No.");
                            RecProdOrd1.SetRange("Heat No.", RecIle."Lot No.");
                            // RecProdOrd1.SetRange("Line No.", RecIle."Document Line No.");
                            if RecProdOrd1.FindSet() then;

                            rec."Prod. Ord Line No." := RecProdOrd1."Line No.";

                            RecPourPlanLine.Reset();
                            RecPourPlanLine.SetRange("Document No.", rec."Heat No.");
                            RecPourPlanLine.SetRange("Sales Order No.", RecProdOrd1."Sales Order No.");
                            RecPourPlanLine.SetRange("Sales Order Line No.", RecProdOrd1."Sales Order Line No.");
                            if RecPourPlanLine.FindSet() then begin
                                if RecpourPlanHdr.Get(RecPourPlanLine."Document No.") then
                                    rec.Grade := RecpourPlanHdr.Grade;
                                Rec.Pour := RecPourPlanLine."Pour Plan Quantity";
                            end;

                            RecPostDespatch.Reset();
                            RecPostDespatch.SetRange("Prod. Ord No.", Rec."Prod. Ord No.");
                            RecPostDespatch.SetRange("Prod. Ord Line No.", Rec."Prod. Ord Line No.");
                            RecPostDespatch.SetRange(posted, true);
                            if RecPostDespatch.FindSet() then begin
                                RecPostDespatch.CalcSums(Ready);
                                RecPostDespatch.CalcSums(Rejection);
                            end;

                            Rec."O.A.Baln" := Rec.Pour - (RecPostDespatch.Ready + RecPostDespatch.Rejection);
                            RecsalesLine.Reset();
                            RecsalesLine.SetRange("Document No.", RecProdOrd1."Sales Order No.");
                            RecsalesLine.SetRange("Line No.", RecProdOrd1."Sales Order Line No.");
                            if RecsalesLine.FindSet() then begin
                                if RecSalesHDR.get(RecsalesLine."Document Type", RecsalesLine."Document No.") then begin
                                    Rec."O.A No." := RecSalesHDR."External Document No.";
                                end;
                                Rec."O.A Sl" := RecsalesLine."PO S.No.";
                            end;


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
}