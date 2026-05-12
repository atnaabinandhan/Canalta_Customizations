page 50121 "Posted Customer Off Entry Card"
{
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Customer Offering Entry Header";
    Caption = 'Posted Customer Offering Entry';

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
                    Caption = 'Customer offering entry No.';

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
            part(Lines; "Customer Offering Entry Line")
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