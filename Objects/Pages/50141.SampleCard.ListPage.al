page 50141 "Sample Card List"
{
    Caption = 'Sample Cards';
    PageType = List;
    SourceTable = "Sample Card";
    CardPageId = "Sample Card";
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Log No."; Rec."Log No.")
                {
                    ApplicationArea = All;
                }
                field("Log Date"; Rec."Log Date")
                {
                    ApplicationArea = All;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Product No."; Rec."Product No.")
                {
                    ApplicationArea = All;
                }
                field("Product Description"; Rec."Product Description")
                {
                    ApplicationArea = All;
                }
                field("Wo. Ref"; Rec."Wo. Ref")
                {
                    ApplicationArea = All;
                }
                field(Grade; Rec.Grade)
                {
                    ApplicationArea = All;
                }
                field("Sample Or Resample"; Rec."Sample Or Resample")
                {
                    ApplicationArea = All;
                }
                field("QA Decision"; Rec."QA Decision")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}