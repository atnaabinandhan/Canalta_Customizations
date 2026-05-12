page 50117 "Customer Offering Entry Card"
{
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Customer Offering Entry Header";
    Caption = 'Customer Offering Entry';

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
                    Caption = 'Customer Offering No.';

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
                        RECCustOffLine: Record "Customer Offering Entry Line";
                    begin
                        RECCustOffLine.Reset();
                        RECCustOffLine.SetRange("Document No.", Rec."No.");
                        if RECCustOffLine.FindSet() then
                            Error('Customer No. cannot be changed because there are lines exist for this Document.');
                    end;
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

    actions
    {
        area(Processing)
        {
            group(Posting)
            {
                Caption = 'Posting';

                action("Post")
                {
                    ApplicationArea = All;
                    Caption = 'Post';
                    ToolTip = 'Posts the Customer Offering Entry.';
                    Image = Post;
                    Visible = v_editable;

                    trigger OnAction()
                    var
                        CustomerOfferingLine: Record "Customer Offering Entry Line";
                    begin
                        if Rec."Customer No." = '' then
                            Error('Customer No. must be specified before posting.');

                        CustomerOfferingLine.SetRange("Document No.", Rec."No.");
                        if not CustomerOfferingLine.FindSet() then
                            Error('There is bothing to post');

                        if Confirm('Do you want to continue posting?\ for ' + Rec."No.", true) then begin
                            Rec.Posted := true;
                            if Rec.Modify() then begin
                                CustomerOfferingLine.Reset();
                                CustomerOfferingLine.SetRange("Document No.", Rec."No.");
                                if CustomerOfferingLine.FindSet() then
                                    CustomerOfferingLine.ModifyAll(Posted, true);
                            end;
                        end;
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
}