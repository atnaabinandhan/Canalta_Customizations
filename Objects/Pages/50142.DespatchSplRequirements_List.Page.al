page 50142 "AT Despatch Spl. Req. List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "AT desptach spl. requirments";
    Caption = 'Despatch Special Requirements';
    // InsertAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupSplReqJournalLines();
                    end;
                }
                field("Heat No."; Rec."Heat No.")
                {
                    ApplicationArea = All;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    ApplicationArea = All;
                }
                field("Prod Ord No."; Rec."Prod Ord No.")
                {
                    ApplicationArea = All;
                }
                field("Prod. Ord Line No."; Rec."Prod. Ord Line No.")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    local procedure LookupSplReqJournalLines()
    var
        SplReqJournal: Record "Special Requirement Journal";
        SplReqJournalLine: Record "Spl Req Journal Line";
        SplReqJournalLine_Temp: Record "Spl Req Journal Line" temporary;
        DespSplReq: Record "AT desptach spl. requirments";
        ProdOrderLine: Record "Prod. Order Line";
        Pg_SplReqJournalLines: Page "Spl Req Journal Lines";
        FirstLine: Boolean;
    begin
        Rec.TestField("Heat No.");
        Rec.TestField("Prod Ord No.");
        Rec.TestField("Prod. Ord Line No.");

        // Step 1: find the journal entries for this heat / production order line and mark their lines
        SplReqJournal.Reset();
        SplReqJournal.SetRange("Heat No.", Rec."Heat No.");
        SplReqJournal.SetRange("Prod. Order No.", Rec."Prod Ord No.");
        SplReqJournal.SetRange("Prod. Order Line No.", Rec."Prod. Ord Line No.");
        if not SplReqJournal.FindSet() then
            Error('No Special Requirement Journal found for Heat No. %1, Prod. Order No. %2, Line No. %3.',
                Rec."Heat No.", Rec."Prod Ord No.", Rec."Prod. Ord Line No.");
        repeat
            SplReqJournalLine.Reset();
            SplReqJournalLine.SetRange("Line No.", SplReqJournal."Line No.");
            SplReqJournalLine.SetRange(Dispatched, false);
            if SplReqJournalLine.FindSet() then
                repeat
                    SplReqJournalLine_Temp := SplReqJournalLine;
                    SplReqJournalLine_Temp.Insert();
                until SplReqJournalLine.Next() = 0;
        until SplReqJournal.Next() = 0;

        // SplReqJournalLine.Reset();
        // SplReqJournalLine.MarkedOnly(true);
        // if SplReqJournalLine_Temp.FindSet() then begin
        SplReqJournalLine_Temp.Reset();
        if SplReqJournalLine_Temp.FindSet() then;
        SplReqJournalLine.Reset();
        repeat
            SplReqJournalLine := SplReqJournalLine_Temp;

            if SplReqJournalLine.Find('=') then
                SplReqJournalLine.Mark(true);

        until SplReqJournalLine_Temp.Next() = 0;
        // end;
        // Message('%1', SplReqJournalLine_Temp.Count);
        if SplReqJournalLine.IsEmpty() then
            Error('No Special Requirement Journal Lines found for Heat No. %1.', Rec."Heat No.");
        SplReqJournalLine.MarkedOnly := true;
        Pg_SplReqJournalLines.SetTableView(SplReqJournalLine);
        Pg_SplReqJournalLines.LookupMode := true;
        if Pg_SplReqJournalLines.RunModal() <> Action::LookupOK then
            exit;

        // Step 2: update the current line with the first pick and insert a line for each additional pick
        Pg_SplReqJournalLines.GetSelectedLines(SplReqJournalLine);
        if not SplReqJournalLine.FindSet() then
            exit;

        ProdOrderLine.Reset();
        ProdOrderLine.SetRange("Prod. Order No.", Rec."Prod Ord No.");
        ProdOrderLine.SetRange("Line No.", Rec."Prod. Ord Line No.");
        if ProdOrderLine.FindFirst() then;

        FirstLine := true;
        repeat
            SplReqJournalLine.CalcFields("Operation No.");
            if FirstLine then begin
                Rec."No." := SplReqJournalLine."No.";
                Rec."Item No." := ProdOrderLine."Item No.";
                Rec.Description := ProdOrderLine.Description;
                Rec."Operation No." := SplReqJournalLine."Operation No.";
                FirstLine := false;
            end else
                if not DespSplReq.Get(SplReqJournalLine."No.", Rec."Document No.", Rec."Document Line No.",
                    Rec."Heat No.", Rec."Prod Ord No.", Rec."Prod. Ord Line No.") then begin
                    DespSplReq.Init();
                    DespSplReq."No." := SplReqJournalLine."No.";
                    DespSplReq."Document No." := Rec."Document No.";
                    DespSplReq."Document Line No." := Rec."Document Line No.";
                    DespSplReq."Heat No." := Rec."Heat No.";
                    DespSplReq."Prod Ord No." := Rec."Prod Ord No.";
                    DespSplReq."Prod. Ord Line No." := Rec."Prod. Ord Line No.";
                    DespSplReq."Item No." := ProdOrderLine."Item No.";
                    DespSplReq.Description := ProdOrderLine.Description;
                    DespSplReq."Operation No." := SplReqJournalLine."Operation No.";
                    DespSplReq.Insert(true);
                end;

            // Modify without trigger: the base table blocks OnModify on processed lines
            SplReqJournalLine.Dispatched := true;
            SplReqJournalLine.Modify();
        until SplReqJournalLine.Next() = 0;

        CurrPage.Update(true);
    end;
}
