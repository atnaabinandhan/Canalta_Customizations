page 50129 "Inward Delivery Note Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Delivery Note Header";
    SourceTableView = where(Posted = const(false));
    Caption = 'Inward Delivery Note';


    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("DC Date"; Rec."DC Date")
                {
                    ApplicationArea = All;
                }

                field("Dept Code"; Rec."Dept Code")
                {
                    ApplicationArea = All;
                }
                field("Dept Name"; Rec."Dept Name")
                {
                    ApplicationArea = all;
                }

                field("SCode"; Rec."Supplier Code")
                {
                    ApplicationArea = All;
                }

                field("Supplier Name"; Rec."Supplier Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field(Purpose; Rec.Purpose)
                {
                    ApplicationArea = All;

                }

                field("Party DC No."; Rec."Party DC No.")
                {
                    ApplicationArea = All;
                }

                field("Party DC Date"; Rec."Party DC Date")
                {
                    ApplicationArea = All;
                }

                field("Vehicle No."; Rec."Vehicle No.")
                {
                    ApplicationArea = All;
                }

                field("Driver Name"; Rec."Driver Name")
                {
                    ApplicationArea = All;
                }

            }
            part("Delivery Lines"; "Inward Delivery Note Lines")
            {
                ApplicationArea = All;
                Caption = 'Delivery Note Lines';
                SubPageLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ReturnableOutwardLines)
            {
                ApplicationArea = All;
                Caption = 'Get Returnable Outward Lines';
                ToolTip = 'Opens the outward delivery note lines of this supplier that are marked as returnable, and copies the selected lines into the inward delivery note.';
                Image = GetLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    GetReturnableOutwardLines();
                end;
            }
            action(Post)
            {
                ApplicationArea = All;
                Caption = 'Post';
                ToolTip = 'Posts the inward delivery note.';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    RecDeliveryLine: Record "Delivery Note Line";
                begin
                    if Rec.Posted then
                        Error('This document is already posted.');

                    Rec.TestField("Supplier Code");

                    RecDeliveryLine.SetRange("Document Type", Rec."Document Type");
                    RecDeliveryLine.SetRange("Document No.", Rec."No.");
                    if RecDeliveryLine.FindSet() then begin
                        RecDeliveryLine.CalcSums("Receivable Qty");
                        if RecDeliveryLine."Receivable Qty" <= 0 then
                            Error('There is nothing to post');
                    end else
                        Error('there is nothing to post');

                    if Confirm('Do you want to post inward delivery note %1?', true, Rec."No.") then begin
                        Rec.Posted := true;
                        if Rec.Modify(true) then begin
                            RecDeliveryLine.ModifyAll(Posted, true);
                        end;
                        Message('Inward delivery note %1 has been posted.', Rec."No.");
                        CurrPage.Update();
                    end;
                end;
            }
        }
    }

    local procedure GetReturnableOutwardLines()
    var
        OutwardHeader: Record "Delivery Note Header";
        OutwardLine: Record "Delivery Note Line";
        OutwardLine1: Record "Delivery Note Line" temporary;
        SelectedLine: Record "Delivery Note Line";
        NewInwardLine: Record "Delivery Note Line";
        OutwardLinesPage: Page "Outward Returnable Lines";
        InwardLine_1: Record "Delivery Note Line";
        DocNoFilter: TextBuilder;
        NextLineNo: Integer;
        AddedCount: Integer;
        PosINwardDeliveryLine: Record "Delivery Note Line";
        PosINwardHDR: Record "Delivery Note Header";
    begin
        Rec.TestField("No.");
        Rec.TestField("Supplier Code");
        if Rec.Posted then
            Error('This document is already posted.');

        OutwardHeader.SetRange("Document Type", OutwardHeader."Document Type"::Outward);
        OutwardHeader.SetRange("Supplier Code", Rec."Supplier Code");
        OutwardHeader.SetRange(Posted, true);
        if OutwardHeader.FindSet() then
            repeat
                if DocNoFilter.Length() > 0 then
                    DocNoFilter.Append('|');
                DocNoFilter.Append(OutwardHeader."No.");
            until OutwardHeader.Next() = 0;

        if DocNoFilter.Length() = 0 then
            Error('No outward delivery notes exist for supplier %1.', Rec."Supplier Code");

        OutwardLine.SetRange("Document Type", OutwardLine."Document Type"::Outward);
        OutwardLine.SetFilter("Document No.", DocNoFilter.ToText());
        OutwardLine.SetRange(Status, OutwardLine.Status::Returnable);
        if OutwardLine.IsEmpty() then
            Error('There are no returnable outward delivery lines for supplier %1.', Rec."Supplier Code");
        repeat
            PosINwardDeliveryLine.Reset();
            PosINwardDeliveryLine.SetRange("Source Document", PosINwardDeliveryLine."Source Document"::Outward);
            PosINwardDeliveryLine.SetRange("Source Document No.", OutwardLine."Document No.");
            PosINwardDeliveryLine.SetRange("Source Document Line No.", OutwardLine."Line No.");
            PosINwardDeliveryLine.SetRange(Posted, true);
            if PosINwardDeliveryLine.FindSet() then begin
                PosINwardDeliveryLine.CalcSums("Receivable Qty");
                if PosINwardDeliveryLine."Receivable Qty" < OutwardLine.Quantity then begin
                    OutwardLine1 := OutwardLine;
                    OutwardLine1.Insert();
                end;
            end else
                if OutwardLine.Posted then begin
                    OutwardLine1 := OutwardLine;
                    OutwardLine1.Insert();
                end;
        until OutwardLine.Next() = 0;


        // OutwardLine1.MarkedOnly := true;
        // Message('%1', OutwardLine1.Count);
        OutwardLine.Reset();
        if OutwardLine1.FindSet() then begin
            repeat
                OutwardLine."Document No." := OutwardLine1."Document No.";
                OutwardLine."Line No." := OutwardLine1."Line No.";
                if OutwardLine.Find() then
                    OutwardLine.Mark(true);
            until OutwardLine1.Next() = 0;
        end;
        OutwardLine.MarkedOnly := true;

        OutwardLinesPage.SetTableView(OutwardLine);
        OutwardLinesPage.LookupMode(true);
        if OutwardLinesPage.RunModal() <> Action::LookupOK then
            exit;

        OutwardLinesPage.SetSelectionFilter(SelectedLine);
        if not SelectedLine.FindSet() then
            exit;

        NewInwardLine.SetRange("Document Type", Rec."Document Type"::Inward);
        NewInwardLine.SetRange("Document No.", Rec."No.");
        if NewInwardLine.FindLast() then
            NextLineNo := NewInwardLine."Line No." + 10000
        else
            NextLineNo := 10000;

        repeat
            InwardLine_1.Reset();
            InwardLine_1.SetRange("Source Document", InwardLine_1."Source Document"::Outward);
            InwardLine_1.SetRange("Source Document No.", SelectedLine."Document No.");
            InwardLine_1.SetRange("Source Document Line No.", SelectedLine."Line No.");
            InwardLine_1.SetRange(Posted, false);
            if not InwardLine_1.FindSet() then begin

                Clear(PosINwardDeliveryLine);
                PosINwardDeliveryLine.Reset();
                PosINwardDeliveryLine.SetRange("Source Document", PosINwardDeliveryLine."Source Document"::Outward);
                PosINwardDeliveryLine.SetRange("Source Document No.", SelectedLine."Document No.");
                PosINwardDeliveryLine.SetRange("Source Document Line No.", SelectedLine."Line No.");
                PosINwardDeliveryLine.SetRange(Posted, true);
                if PosINwardDeliveryLine.FindSet() then
                    PosINwardDeliveryLine.CalcSums("Receivable Qty");

                NewInwardLine.Init();
                NewInwardLine."Document Type" := Rec."Document Type"::Inward;
                NewInwardLine."Document No." := Rec."No.";
                NewInwardLine."Line No." := NextLineNo;
                NewInwardLine."Item Code" := SelectedLine."Item Code";
                NewInwardLine."Item Name" := SelectedLine."Item Name";
                NewInwardLine."HSN Code" := SelectedLine."HSN Code";
                NewInwardLine."Heat No." := SelectedLine."Heat No.";
                NewInwardLine.Quantity := SelectedLine.Quantity;
                NewInwardLine.Unit := SelectedLine.Unit;
                NewInwardLine.Status := SelectedLine.Status;
                NewInwardLine."Receivable Qty" := SelectedLine.Quantity - PosINwardDeliveryLine."Receivable Qty";
                NewInwardLine.Value := SelectedLine.Value;
                NewInwardLine.Remarks := SelectedLine.Remarks;
                NewInwardLine."Source Document" := SelectedLine."Document Type"::Outward;
                NewInwardLine."Source Document No." := SelectedLine."Document No.";
                NewInwardLine."Source Document Line No." := SelectedLine."Line No.";
                NewInwardLine."Available QTY" := SelectedLine.Quantity - PosINwardDeliveryLine."Receivable Qty";
                NewInwardLine.Insert();
                NextLineNo += 10000;
                AddedCount += 1;
            end;
        until SelectedLine.Next() = 0;

        CurrPage.Update(false);
        Message('%1 returnable line(s) added to inward delivery note %2.', AddedCount, Rec."No.");
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        RecGL_Setup: Record "General Ledger Setup";
        NoSeries: Codeunit "No. Series";
    begin
        RecGL_Setup.get();
        Rec."Document Type" := Rec."Document Type"::Inward;
        Rec."No." := NoSeries.GetNextNo(RecGL_Setup."Inward Delivery Note Nos");


    end;

    // trigger OnAfterGetRecord()
    // begin
    //     UpdateDeptName();
    // end;


    // local procedure LookupDepartment(var SelectedCode: Code[20]): Boolean
    // var
    //     GLSetup: Record "General Ledger Setup";
    //     DimValue: Record "Dimension Value";
    //     DimValuePage: Page "Dimension Values";
    // begin
    //     GLSetup.Get();

    //     if GLSetup."Department Dimension" = '' then
    //         Error('Department Dimension is not configured in General Ledger Setup.');

    //     DimValue.Reset();
    //     DimValue.SetRange("Dimension Code", GLSetup."Department Dimension");

    //     DimValuePage.SetTableView(DimValue);
    //     DimValuePage.LookupMode(true);

    //     if DimValuePage.RunModal() = Action::LookupOK then begin
    //         DimValuePage.GetRecord(DimValue);
    //         SelectedCode := DimValue.Code;
    //         exit(true);
    //     end;

    //     exit(false);
    // end;


    // local procedure UpdateDeptName()
    // var
    //     GLSetup: Record "General Ledger Setup";
    //     DimValue: Record "Dimension Value";
    // begin
    //     DeptNameTxt := '';

    //     if Rec."Dept Code" = '' then
    //         exit;

    //     GLSetup.Get();
    //     if GLSetup."Department Dimension" = '' then
    //         exit;

    //     if DimValue.Get(GLSetup."Department Dimension", Rec."Dept Code") then
    //         DeptNameTxt := DimValue.Name;
    // end;

    // local procedure ValidateDepartmentCode()
    // var
    //     GLSetup: Record "General Ledger Setup";
    //     DimValue: Record "Dimension Value";
    // begin
    //     if Rec."Dept Code" = '' then
    //         exit;

    //     GLSetup.Get();

    //     if GLSetup."Department Dimension" = '' then
    //         Error('Department Dimension is not configured in General Ledger Setup.');

    //     DimValue.Reset();
    //     DimValue.SetRange(
    //         "Dimension Code",
    //         GLSetup."Department Dimension");

    //     DimValue.SetRange(
    //         Code,
    //         Rec."Dept Code");

    //     if not DimValue.FindFirst() then
    //         Error(
    //             'Department Code %1 does not exist in Dimension %2.',
    //             Rec."Dept Code",
    //             GLSetup."Department Dimension");
    // end;

    // var
    //     DeptNameTxt: Text;

}
