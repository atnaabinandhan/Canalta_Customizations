page 50143 "AT Despatch Spl. Req. Listpart"
{
    PageType = ListPart;
    // ApplicationArea = All;
    // UsageCategory = Lists;
    SourceTable = "desptach spl. requirments-Temp";
    SourceTableTemporary = true;
    Caption = 'Despatch Special Requirements';
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = all;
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

    procedure LoadData(HeatNo: Code[20]; DespatchNo: code[20]; Templatecode: code[20])
    var
        RecDespatchsplRequirment: Record "AT desptach spl. requirments";
        RecSplecRecJnl: Record "Special Requirement Journal";
        RecWorkcenter: Record "Work Center";
    begin
        Rec.Reset();
        Rec.DeleteAll();
        if HeatNo <> '' then
            RecDespatchsplRequirment.SetFilter("Heat No.", HeatNo);
        RecDespatchsplRequirment.SetRange("Document No.", DespatchNo);
        if RecDespatchsplRequirment.FindSet() then
            repeat
                RecSplecRecJnl.Reset();
                RecSplecRecJnl.SetRange("Heat No.", RecDespatchsplRequirment."Heat No.");
                RecSplecRecJnl.SetRange("Operation No.", RecDespatchsplRequirment."Operation No.");
                if RecSplecRecJnl.FindSet() then
                    RecSplecRecJnl.CalcFields("Work Center No.");

                if RecWorkcenter.Get(RecSplecRecJnl."Work Center No.") then;
                if Templatecode = RecWorkcenter."Template Code" then begin
                    Rec.Init();
                    Rec.TransferFields(RecDespatchsplRequirment);
                    Rec.Insert(false);
                end;
            until RecDespatchsplRequirment.Next() = 0;
        if Rec.FindFirst() then;
        CurrPage.Update(false);
    end;
}
