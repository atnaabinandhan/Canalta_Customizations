page 50108 "Post. Subcon Bill Subform"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "Subcontracting Bill Line";
    InsertAllowed = false;


    layout
    {
        area(content)
        {
            repeater(Lines)
            {
                field("PO No."; Rec."PO No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the purchase order number.';
                    Editable = false;
                }
                field("SL No."; Rec."SL No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the serial number.';
                }
                field("Product Code"; Rec."Product Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the product code.';
                    Editable = false;
                }
                field("Product Name"; Rec."Product Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the product name.';
                    Editable = false;
                }
                field("Heat No."; Rec."Heat No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the heat number.';
                    Editable = false;
                }
                field(Grade; Rec.Grade)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the grade.';
                    Editable = false;
                }
                field("Pour Date"; Rec."Pour Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the pour date.';
                    Editable = false;
                }
                field("Pour QTY"; Rec."Pour QTY")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the pour quantity.';
                    Editable = false;
                }
                field("Balance QTY"; Rec."Balance QTY")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the balance quantity.';
                    Style = Attention;
                    StyleExpr = Rec."Balance QTY" < 0;
                    Editable = false;
                }
                field("Send QTY"; Rec."Send QTY")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the send quantity.';
                }
                field("Unit Weight"; Rec."Unit Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit weight.';
                    Editable = false;
                }
                field("Total Wt"; Rec."Total Wt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total weight.';
                    Editable = false;
                }
                field("Percentage %"; Rec."Percentage %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the percentage.';
                }
                field(Rate; Rec.Rate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the rate.';
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies remarks.';
                }
            }
        }
    }
}