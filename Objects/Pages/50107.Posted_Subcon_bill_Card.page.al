page 50107 "Post. Subcontracting Bill Card"
{
    Caption = 'Posted Subcontracting Bill Entry';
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
                field("Process"; Rec."Process")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the work center process.';
                }
                field("Contractor"; Rec."Contractor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contractor vendor.';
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