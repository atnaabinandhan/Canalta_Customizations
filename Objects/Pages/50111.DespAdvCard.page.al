page 50111 "Despatch Advice Card"
{
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Despatch Advice Header";
    Caption = 'Despatch Advice';

    layout
    {
        area(Content)
        {

            group(General)
            {
                Caption = 'General';
                Editable = v_editable;

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document number.';
                    Caption = 'Despatch Advice No.';

                    // trigger OnAssistEdit()
                    // begin
                    //     if Rec.AssistEdit(xRec) then
                    //         CurrPage.Update();
                    // end;
                }

                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer number.';

                    trigger OnValidate()
                    var
                        RecDespatchLine: Record "Despatch Advice Lines";
                    begin
                        RecDespatchLine.Reset();
                        RecDespatchLine.SetRange("Document No.", Rec."No.");
                        if RecDespatchLine.FindSet() then
                            Error('Customer No. cannot be changed because there are lines exist for this despatch advice.');
                    end;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer name.';
                }
            }
            part(Lines; "Despatch Advice Subform")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No.");
                UpdatePropagation = Both;
                Editable = v_editable;

            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Posting)
            {
                Caption = 'Posting';
                ShowAs = SplitButton;
                action("Post")
                {
                    ApplicationArea = All;
                    Caption = 'Post';
                    ToolTip = 'Posts the despatch advice.';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;

                    Visible = v_editable;

                    trigger OnAction()
                    var
                        DespatchAdvLines: Record "Despatch Advice Lines";
                        JnlPosting: Codeunit "Item Jnl.-Post Batch";
                        RecItemJnl: Record "Item Journal Line";
                        RecGlSetup: Record "General Ledger Setup";
                        RecwhseRequest: Record "Warehouse Request";
                        RecProdOrd: Record "Prod. Order Line";
                        RecSalesLine: Record "Sales Line";
                    begin
                        if Rec."Customer No." = '' then
                            Error('Customer No. must be specified before posting.');

                        DespatchAdvLines.SetRange("Document No.", Rec."No.");
                        if not DespatchAdvLines.FindSet() then
                            Error('There is Nothing to post');

                        repeat
                            CheckSplRequirements(DespatchAdvLines);
                        until DespatchAdvLines.Next() = 0;

                        if Confirm('Do you want to continue posting?\ for ' + Rec."No.", true) then begin
                            Rec.Posted := true;
                            if Rec.Modify() then begin
                                DespatchAdvLines.Reset();
                                DespatchAdvLines.SetRange("Document No.", Rec."No.");
                                if DespatchAdvLines.FindSet() then
                                    repeat
                                        if DespatchAdvLines.Ready > DespatchAdvLines."O.A.Baln" then
                                            Error('O.A Balance Should not be greater than Ready Quantity for The Item: %1 Line: %2', DespatchAdvLines.Product, DespatchAdvLines."Line No.");

                                        if DespatchAdvLines."Swaped Line" or DespatchAdvLines."Reversal Swap" then
                                            if DespatchAdvLines.Ready > DespatchAdvLines."Swap Balance Qty" then
                                                Error('Ready Quantity Should not be greater than Swap Balance Quantity for The Item: %1 Line: %2', DespatchAdvLines.Product, DespatchAdvLines."Line No.");

                                        DespatchAdvLines.Validate(Posted, true);
                                        JournalPosting(DespatchAdvLines);
                                        DespatchAdvLines.Modify();
                                    until DespatchAdvLines.Next() = 0;
                            end;
                        end;

                        if RecGlSetup.get() then;
                        RecItemJnl.SetRange("Journal Template Name", RecGlSetup."AT Dispatch Template");
                        RecItemJnl.SetRange("Journal Batch Name", RecGlSetup."AT Dispatch Batch");
                        if RecItemJnl.FindSet() then
                            JnlPosting.Run(RecItemJnl);

                        RecProdOrd.Reset();
                        RecProdOrd.SetRange("Prod. Order No.", DespatchAdvLines."Prod. Ord No.");
                        recprodOrd.SetRange("Line No.", DespatchAdvLines."Prod. Ord Line No.");
                        if RecProdOrd.FindSet() then begin
                            RecSalesLine.Reset();
                            if RecSalesLine.get(RecSalesLine."Document Type"::Order, RecProdOrd."Sales Order No.", RecProdOrd."Sales Order Line No.") then begin
                            end;

                            // RecwhseRequest.Init();
                            // RecwhseRequest.validate(Type, RecwhseRequest.Type::Outbound);
                            // RecwhseRequest.Validate("Location Code", RecSalesLine."Location Code");
                            // RecwhseRequest.Validate("Source Type", 50105);
                            // RecwhseRequest.Validate("Source Subtype", 0);
                            // recwhseRequest.Validate("Source No.", Rec."No.");
                            // RecwhseRequest.Insert();
                            // RecwhseRequest.Validate("Destination Type", RecwhseRequest."Destination Type"::Location);
                            // RecwhseRequest.Validate("Destination No.", RecSalesLine."Location Code");
                            // RecwhseRequest.Validate("Document Status", RecwhseRequest."Document Status"::Released);
                            // RecwhseRequest.Modify();
                        end;
                    end;
                }
                action("delete")
                {
                    ApplicationArea = all;
                    trigger OnAction()
                    var
                        RecItemJnl: Record "Item Journal Line";
                        RecGlSetup: Record "General Ledger Setup";
                        itemtrack: Record "Tracking Specification";
                    begin
                        if RecGlSetup.get() then;
                        // RecItemJnl.SetRange("Journal Template Name", RecGlSetup."AT Dispatch Template");
                        // RecItemJnl.SetRange("Journal Batch Name", RecGlSetup."AT Dispatch Batch");
                        // if RecItemJnl.FindSet() then
                        //     RecItemJnl.DeleteAll();

                        if itemtrack.FindSet() then
                            itemtrack.DeleteAll();
                    end;
                }
            }
        }
    }
    var
        v_editable: Boolean;
        V_Visible: Boolean;

    trigger OnAfterGetRecord()

    begin
        if Rec.Posted then begin
            v_editable := false;
        end
        else begin
            v_editable := true;
        end;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if Rec.Posted then begin
            v_editable := false;
        end
        else begin
            v_editable := true;
        end;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec."Document Type" := Rec."Document Type"::"Despatch Advice";
    end;

    local procedure CheckSplRequirements(DespatchAdvLine: Record "Despatch Advice Lines")
    var
        DespSplReq: Record "AT desptach spl. requirments";
        SplReqCount: Integer;
        SplReqJnl: Record "Special Requirement Journal";
        TempSplReqJnl: Record "Special Requirement Journal" temporary;
        SplRequirmentJnlLine: Record "Spl Req Journal Line";
    begin
        SplReqJnl.Reset();
        SplReqJnl.SetRange("Heat No.", DespatchAdvLine."Heat No.");
        SplReqJnl.SetRange("Prod. Order No.", DespatchAdvLine."Prod. Ord No.");
        SplReqJnl.SetRange("Prod. Order Line No.", DespatchAdvLine."Prod. Ord Line No.");
        SplReqJnl.SetRange(Status, SplReqJnl.Status::Completed);
        if SplReqJnl.FindSet() then begin
            repeat
                SplRequirmentJnlLine.Reset();
                SplRequirmentJnlLine.SetRange("Line No.", SplReqJnl."Line No.");
                if SplRequirmentJnlLine.FindSet() then begin
                    TempSplReqJnl := SplReqJnl;
                    TempSplReqJnl.Insert();
                end;
            until SplReqJnl.Next() = 0;
        end;

        if TempSplReqJnl.FindSet() then;
        repeat
            DespSplReq.SetRange("Document No.", DespatchAdvLine."Document No.");
            DespSplReq.SetRange("Document Line No.", DespatchAdvLine."Line No.");
            DespSplReq.SetRange("Operation No.", TempSplReqJnl."Operation No.");
            SplReqCount := DespSplReq.Count();
            if SplReqCount <> DespatchAdvLine.Ready then
                Error('Ready Quantity %1 does not match the number of Despatch Special Requirements %2 for the Item: %3 Line: %4 opertaion No.: %5',
                    DespatchAdvLine.Ready, SplReqCount, DespatchAdvLine.Product, DespatchAdvLine."Line No.", TempSplReqJnl."Operation No.");
        until TempSplReqJnl.Next() = 0;
    end;

    local procedure JournalPosting(RecDisaptchline: Record "Despatch Advice Lines")
    var
        RecGLSetup: Record "General Ledger Setup";
        RecitemJnl: Record "Item Journal Line";
        RecProdOrd: Record "Prod. Order Line";
        LineNo: Integer;
        RecSalesOrd: Record "Sales Line";
        RecIle: Record "Item Ledger Entry";
        ReservationEntry: Record "Reservation Entry";
        NextNo: Integer;
    begin
        if RecGLSetup.get() then;

        if RecGLSetup."AT Dispatch Template" = '' then
            Error('AT Dispatch Template must be setup in General Ledger Setup.');
        if RecGLSetup."AT Dispatch Batch" = '' then
            Error('AT Dispatch Batch must be setup in General Ledger Setup.');

        RecProdOrd.Reset();
        RecProdOrd.SetRange("Prod. Order No.", RecDisaptchline."Prod. Ord No.");
        RecProdOrd.SetRange("Line No.", RecDisaptchline."Prod. Ord Line No.");
        if RecProdOrd.FindSet() then;

        recsalesOrd.Reset();
        RecSalesOrd.SetRange("Document No.", RecProdOrd."Sales Order No.");
        RecSalesOrd.SetRange("Line No.", RecProdOrd."Sales Order Line No.");
        if RecSalesOrd.FindSet() then;

        RecitemJnl.Reset();
        RecitemJnl.SetRange("Journal Template Name", RecGLSetup."AT Dispatch Template");
        RecitemJnl.SetRange("Journal Batch Name", RecGLSetup."AT Dispatch Batch");
        if RecitemJnl.FindLast() then
            LineNo := RecitemJnl."Line No." + 10000
        else
            LineNo := 10000;

        RecitemJnl.Init();
        RecitemJnl.Validate("Journal Template Name", RecGLSetup."AT Dispatch Template");
        RecitemJnl.Validate("Journal Batch Name", RecGLSetup."AT Dispatch Batch");
        RecitemJnl.Validate("Line No.", LineNo);
        RecitemJnl.Validate("Posting Date", WorkDate());
        RecitemJnl.Validate("Entry Type", RecitemJnl."Entry Type"::Transfer);
        RecitemJnl.Validate("Entry Type", RecitemJnl."Entry Type"::Transfer);
        RecitemJnl.Validate("Document No.", RecDisaptchline."Document No.");
        RecitemJnl.Validate("Document Line No.", RecDisaptchline."Line No.");
        RecitemJnl.Validate("Item No.", RecDisaptchline.Product);
        RecitemJnl.Validate("Posting Date", rec.Date);
        RecitemJnl.Validate("Location Code", RecProdOrd."Location Code");
        RecitemJnl.Validate("New Location Code", RecSalesOrd."Location Code");
        RecitemJnl.Validate("Quantity", RecDisaptchline.Ready);
        if RecProdOrd."Bin Code" <> '' then
            RecitemJnl.Validate("Bin Code", RecProdOrd."Bin Code");
        if RecSalesOrd."Bin Code" <> '' then
            RecitemJnl.Validate("New Bin Code", RecSalesOrd."Bin Code");
        RecitemJnl.Validate("Variant Code", RecProdOrd."Variant Code");
        // RecitemJnl.Validate("Lot No.", RecDisaptchline."Heat No.");
        // RecitemJnl.Validate("Lot No.", RecDisaptchline."Heat No.");

        RecitemJnl."Lot No." := RecDisaptchline."Heat No.";

        // RecitemJnl.Validate("New Lot No.", RecDisaptchline."Heat No.");

        // RecIle.Reset();
        // RecIle.SetRange("Document No.", RecProdOrd."Prod. Order No.");
        // RecIle.SetRange("Lot No.", RecDisaptchline."Heat No.");
        // if RecIle.FindSet() then
        RecitemJnl."Applies-to Entry" := RecDisaptchline."ILE Entry No.";

        if RecitemJnl.Insert() then begin
            ReservationEntry.Reset();
            if ReservationEntry.FindLast() then
                NextNo := ReservationEntry."Entry No." + 1
            else
                NextNo := 1;

            ReservationEntry.Init();
            ReservationEntry."Entry No." := NextNo;
            ReservationEntry."Item No." := RecitemJnl."Item No.";
            ReservationEntry."Variant Code" := RecitemJnl."Variant Code";
            ReservationEntry."Location Code" := RecitemJnl."Location Code";
            ReservationEntry.Validate("Quantity (Base)", -RecitemJnl."Quantity (Base)");
            ReservationEntry."Reservation Status" := ReservationEntry."Reservation Status"::Prospect;
            ReservationEntry."Source Type" := Database::"Item Journal Line";
            ReservationEntry."Source Subtype" := ReservationEntry."Source Subtype"::"4";
            ReservationEntry."Source ID" := RecitemJnl."Journal Template Name";
            ReservationEntry."Source Batch Name" := RecitemJnl."Journal Batch Name";
            ReservationEntry."Source Ref. No." := RecitemJnl."Line No.";
            ReservationEntry."Qty. per Unit of Measure" := RecitemJnl."Qty. per Unit of Measure";
            ReservationEntry.VALIDATE("Lot No.", RecitemJnl."Lot No.");
            ReservationEntry.VALIDATE("New Lot No.", RecitemJnl."Lot No.");
            ReservationEntry."Item Tracking" := ReservationEntry."Item Tracking"::"Lot No.";
            ReservationEntry."Created By" := UserId;
            ReservationEntry.Positive := false;
            ReservationEntry."Appl.-to Item Entry" := RecitemJnl."Applies-to Entry";
            ReservationEntry."Creation Date" := WorkDate();
            ReservationEntry.Insert();
        end;
    end;
}