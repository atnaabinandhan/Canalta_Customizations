pageextension 50120 "AT Qlty. Inspection" extends "Qlty. Inspection"
{
    layout
    {
        addlast(General)
        {
            field("AT Created By"; Rec."AT Created By")
            {
                ApplicationArea = All;
            }
            field("AT Approved By"; Rec."AT Approved By")
            {
                ApplicationArea = All;
            }
        }

        addafter(ControlInfo)
        {
            group("Customer Info")
            {
                Caption = 'Customer Info';
                Editable = false;

                field("AT Despatch Advice No."; Rec."AT Despatch Advice No.")
                {
                    ApplicationArea = All;
                }
                field("AT Customer No."; Rec."AT Customer No.")
                {
                    ApplicationArea = All;
                }
                field("AT Customer Name"; Rec."AT Customer Name")
                {
                    ApplicationArea = All;
                }
                field("AT Sales Order No."; Rec."AT Sales Order No.")
                {
                    ApplicationArea = All;
                }
                field("AT PO No."; Rec."AT PO No.")
                {
                    ApplicationArea = All;
                }
                field("AT Drawing No."; Rec."AT Drawing No.")
                {
                    ApplicationArea = All;
                }
                field("AT Grade"; Rec."AT Grade")
                {
                    ApplicationArea = All;
                }
                field(Standard; Rec."AT Standard")
                {
                    ApplicationArea = All;
                }
            }
        }

        addafter(Lines)
        {
            part("SpecialRequirments"; "AT Despatch Spl. Req. Listpart")
            {
                // SubPageLink = "Heat No." = field("Source Lot No.");
                ApplicationArea = all;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.SpecialRequirments.Page.LoadData(Rec."Source Lot No.", Rec."AT Despatch Advice No.", Rec."Template Code");
    end;
}
