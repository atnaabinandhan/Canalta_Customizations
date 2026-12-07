pageextension 50118 "AT Spl Req Journal Lines Ext" extends "Spl Req Journal Lines"
{
    layout
    {
        addafter(Processed)
        {
            field(Dispatched; Rec.Dispatched)
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter("No.")
        {
            field("Operation No."; Rec."Operation No.")
            {
                ApplicationArea = all;
            }
            field(Description; Rec.Description)
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        addlast(Processing)
        {
            action("Clear Dispatch")
            {
                ApplicationArea = all;

                Image = ClearLog;
                trigger OnAction()
                var
                    RecsplreqLine: Record "Spl Req Journal Line";
                begin
                    GetSelectedLines(RecsplreqLine);
                    RecsplreqLine.ModifyAll(Dispatched, false);
                end;
            }
        }
    }

    procedure GetSelectedLines(var SplReqJournalLine: Record "Spl Req Journal Line")
    begin
        CurrPage.SetSelectionFilter(SplReqJournalLine);
    end;
}
