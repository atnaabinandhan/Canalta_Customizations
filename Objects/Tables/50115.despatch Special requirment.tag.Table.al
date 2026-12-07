table 50115 "AT desptach spl. requirments"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Heat No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Document Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Prod Ord No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Prod. Ord Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Item No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Description"; text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Operation No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "No.", "Document No.", "Document Line No.", "Heat No.", "Prod Ord No.", "Prod. Ord Line No.")
        {
            Clustered = true;
        }
    }



    trigger OnDelete()
    var
        SplReqJournal: Record "Special Requirement Journal";
        SplReqJournalLine: Record "Spl Req Journal Line";
    begin
        SplReqJournal.Reset();
        SplReqJournal.SetRange("Heat No.", Rec."Heat No.");
        SplReqJournal.SetRange("Prod. Order No.", Rec."Prod Ord No.");
        SplReqJournal.SetRange("Prod. Order Line No.", Rec."Prod. Ord Line No.");
        if not SplReqJournal.FindSet() then
            exit;

        repeat
            SplReqJournalLine.Reset();
            SplReqJournalLine.SetRange("Line No.", SplReqJournal."Line No.");
            SplReqJournalLine.SetRange("No.", Rec."No.");
            SplReqJournalLine.SetRange(Dispatched, true);
            if SplReqJournalLine.FindSet() then
                SplReqJournalLine.ModifyAll(Dispatched, false);
        until SplReqJournal.Next() = 0;
    end;



}