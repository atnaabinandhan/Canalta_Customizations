pageextension 50101 "AT Released Prod order Subform" extends "Released Prod. Order Lines"
{


    actions
    {


        addafter("&Line")
        {

            action(Parameters)
            {
                ApplicationArea = Manufacturing;
                Caption = 'Parameters';
                Image = Card;
                // Promoted = true;
                // PromotedCategory = Process;
                ToolTip = 'Set parameters for production journal.';
                // RunObject = page "AT Melting parameters";
                // RunPageLink = "Document No" = field("Prod. Order No."), "Document Line No." = field("Line No.");
                // RunPageMode = Edit;
                trigger OnAction()
                var
                    RecMeltParam: Record "AT Melting Parameters";

                begin
                    RecMeltParam.Reset();
                    RecMeltParam.SetRange("Document No", Rec."Prod. Order No.");
                    RecMeltParam.SetRange("Document Line No.", Rec."Line No.");
                    // RecMeltParam.SetRange("Document No", Rec."Document No.");
                    if NOT RecMeltParam.FindSet() then begin
                        RecMeltParam.Init();
                        // RecMeltParam."Journal Batch Name" := Rec."Journal Batch Name";
                        // RecMeltParam."Journal Template Name" := Rec."Journal Template Name";
                        // RecMeltParam."Source No" := Rec."Source No.";
                        RecMeltParam."Document No" := Rec."Prod. Order No.";
                        RecMeltParam."Document Line No." := Rec."Line No.";
                        RecMeltParam.Insert(true);
                        Commit();
                    end;
                    Page.RunModal(Page::"AT Melting parameters", RecMeltParam);

                end;

            }
        }
    }

}