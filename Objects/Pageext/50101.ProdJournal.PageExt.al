pageextension 50101 "Production Journal page" extends "Production Journal"
{


    actions
    {


        addafter("&Print")
        {

            action(Parameters)
            {
                ApplicationArea = Manufacturing;
                Caption = 'Parameters';
                Image = Card;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Set parameters for production journal.';
                trigger OnAction()
                var
                    RecMeltParam: Record "AT Melting Parameters";

                begin
                    RecMeltParam.Reset();
                    RecMeltParam.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                    RecMeltParam.SetRange("Journal Template Name", Rec."Journal Template Name");
                    RecMeltParam.SetRange("Document No", Rec."Document No.");
                    if NOT RecMeltParam.FindSet() then begin
                        RecMeltParam.Init();
                        RecMeltParam."Journal Batch Name" := Rec."Journal Batch Name";
                        RecMeltParam."Journal Template Name" := Rec."Journal Template Name";
                        RecMeltParam."Source No" := Rec."Source No.";
                        RecMeltParam."Document No" := Rec."Document No.";
                        RecMeltParam.Insert(true);
                        Commit();
                    end;
                    Page.RunModal(Page::"AT Melting parameters", RecMeltParam);
                end;

            }
        }
    }

}