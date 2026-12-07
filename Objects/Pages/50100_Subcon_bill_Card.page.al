page 50100 "Subcontracting Bill Card"
{
    Caption = 'Subcontracting Bill Entry';
    PageType = Document;
    SourceTable = "Subcontracting Bill Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = V_Editable;
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the subcontracting bill.';

                }
                field("Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the subcontracting bill.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date for filtering capacity ledger entries.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date for filtering capacity ledger entries.';
                }
                field("Process"; Rec."Process")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the work center process.';
                }
                field("Contractor"; Rec."Contractor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contractor vendor.';

                    trigger OnValidate()
                    var
                        RecSubconbillLine: Record "Subcontracting Bill Line";
                    begin
                        RecSubconbillLine.Reset();
                        RecSubconbillLine.SetRange("Document No.", Rec."No.");
                        if RecSubconbillLine.FindSet() then
                            Error('Subcontracting Bill Line Exist for the document; So the action restricted');
                    end;
                }
                field("Contractor Name"; Rec."Contractor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contractor name.';
                }

            }
            part(Lines; "Subcontracting Bill Subform")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No.");
                UpdatePropagation = Both;
                Editable = V_Editable;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(PoSt)
            {
                ApplicationArea = All;
                Caption = 'Post';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                //ToolTip = 'Print the subcontracting bill.';

                trigger OnAction()
                var
                    SubconLine: Record "Subcontracting Bill Line";
                begin

                    if Confirm('Do you want to continue posting the subcontracting bill?\ for ' + Rec."No.", true) then begin
                        if Rec.Contractor = '' then
                            Error('Contractor must be specified before posting.');

                        Rec.Validate(Posted, true);
                        if rec.Modify() then begin
                            SubconLine.Reset();
                            SubconLine.SetRange("Document No.", Rec."No.");
                            if SubconLine.FindSet() then
                                SubconLine.ModifyAll(Posted, true);
                        end;
                    end;

                end;
            }
            // action(unpost)
            // {
            //     ApplicationArea = All;
            //     Caption = 'Unpost';
            //     Image = Delete;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     //ToolTip = 'Print the subcontracting bill.';

            //     trigger OnAction()
            //     var
            //         SubconLine: Record "Subcontracting Bill Line";
            //     begin
            //         Rec.Validate(Posted, false);
            //         if rec.Modify() then begin
            //             SubconLine.Reset();
            //             SubconLine.SetRange("Document No.", Rec."No.");
            //             if SubconLine.FindSet() then
            //                 SubconLine.ModifyAll(Posted, false);
            //         end;

            //     end;
            // }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)

    begin
        V_Editable := true;
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec.Posted then
            V_Editable := false
        else
            V_Editable := true;
    end;

    var
        V_Editable: Boolean;
}