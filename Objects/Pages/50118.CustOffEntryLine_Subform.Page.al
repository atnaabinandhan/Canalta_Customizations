page 50118 "Customer Offering Entry Line"
{
    PageType = ListPart;
    ApplicationArea = All;
    SourceTable = "Customer Offering Entry Line";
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
                        ReleasedProdPage: page "AT Rel production order lines";
                        RecProdOrd: Record "Prod. Order Line";
                        RecProdOrd1: Record "Prod. Order Line";
                        CustomerOfferingLine: Record "Customer Offering Entry Line";
                        RecSalesHDR: Record "Sales Header";
                        RecsalesLine: Record "Sales Line";
                        CustomerOfferingHDR: Record "Customer Offering Entry Header";
                        TempprodOrdLine: Record "Prod. Order Line" temporary;

                    begin
                        if CustomerOfferingHDR.Get(Rec."Document No.") then;
                        RecsalesLine.Reset();
                        RecsalesLine.SetRange("Bill-to Customer No.", CustomerOfferingHDR."Customer No.");
                        if RecsalesLine.FindSet() then
                            repeat
                                RecProdOrd.Reset();
                                RecProdOrd.SetRange("Sales Order No.", RecsalesLine."Document No.");
                                RecProdOrd.SetRange("Sales Order Line No.", RecsalesLine."Line No.");
                                RecProdOrd.SetRange(Status, RecProdOrd.Status::Released);
                                if RecProdOrd.FindSet() then
                                    repeat
                                        TempprodOrdLine.Init();
                                        TempprodOrdLine := RecProdOrd;
                                        TempprodOrdLine.Insert();
                                    until RecProdOrd.Next() = 0;
                            until RecsalesLine.Next() = 0;


                        RecProdOrd.Reset();
                        if TempprodOrdLine.FindSet() then
                            repeat
                                // RecProdOrd.SetRange("Prod. Order No.", TempprodOrdLine."Prod. Order No.");
                                // if RecProdOrd.FindSet() then

                                RecProdOrd."Prod. Order No." := TempprodOrdLine."Prod. Order No.";
                                if RecProdOrd.Find('=') then
                                    RecProdOrd.Mark(true);
                            until TempprodOrdLine.Next() = 0;
                        RecProdOrd.MarkedOnly(true);

                        TempprodOrdLine.Reset();
                        if TempprodOrdLine.FindSet() then;

                        ReleasedProdPage.SetTableView(RecProdOrd);
                        ReleasedProdPage.LookupMode(true);

                        if ReleasedProdPage.RunModal() = Action::LookupOK then begin
                            ReleasedProdPage.GetRecord(RecProdOrd1);
                            Rec."Heat No." := RecProdOrd1."Heat No.";
                            Rec."Prod. Ord NO" := RecProdOrd1."Prod. Order No.";
                            Rec."Prod. Ord Line No." := RecProdOrd1."Line No.";
                            Rec.Pour := RecProdOrd1."Finished Quantity";
                            Rec.Product := RecProdOrd1."Item No.";
                            Rec.Grade := '';

                            CustomerOfferingLine.Reset();
                            CustomerOfferingLine.SetRange("Prod. Ord NO", Rec."Prod. Ord NO");
                            CustomerOfferingLine.SetRange("Prod. Ord Line No.", Rec."Prod. Ord Line No.");
                            CustomerOfferingLine.SetRange(posted, true);
                            if CustomerOfferingLine.FindSet() then begin
                                CustomerOfferingLine.CalcSums(Ready);
                                CustomerOfferingLine.CalcSums(Rejection);
                            end;

                            Rec."O.A.Baln" := Rec.Pour - (CustomerOfferingLine.Ready + CustomerOfferingLine.Rejection);
                            RecsalesLine.Reset();
                            RecsalesLine.SetRange("Document No.", RecProdOrd1."Sales Order No.");
                            RecsalesLine.SetRange("Line No.", RecProdOrd1."Sales Order Line No.");
                            if RecsalesLine.FindSet() then begin
                                if RecSalesHDR.get(RecsalesLine."Document Type", RecsalesLine."Document No.") then begin
                                    Rec."O.A No" := RecSalesHDR."External Document No.";
                                end;
                                Rec."O.A Sl" := RecsalesLine."PO S.No.";
                            end;
                            Rec.Modify();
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
                field("O.A No"; Rec."O.A No")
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
                field("LC No"; Rec."LC No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the LC number.';
                }
            }
        }
    }


}