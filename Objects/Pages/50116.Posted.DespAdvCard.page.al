page 50116 "Posted Despatch Advice Card"
{
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Despatch Advice Header";
    Caption = 'Posted Despatch Advice';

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
}