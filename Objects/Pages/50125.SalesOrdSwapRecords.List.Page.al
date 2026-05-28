page 50125 "AT Sales Ord Swap Records"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "AT Sales Oder Swap";
    Caption = 'Swaped Sales Orders List';
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTableView = order(descending);

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                // field("Sr No."; Rec."Sr No.")
                // {
                //     ApplicationArea = All;
                // }
                field("Planned Sales Order"; Rec."Planned Sales Order")
                {
                    ApplicationArea = All;
                }
                field("Planned Sales order Line No."; Rec."Planned Sales order Line No.")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field(Grade; Rec.Grade)
                {
                    ApplicationArea = All;
                }
                field("Planned Heat No."; Rec."Planned Heat No.")
                {
                    ApplicationArea = All;
                }
                field("Planned Prod. Ord No."; Rec."Planned Prod. Ord No.")
                {
                    ApplicationArea = All;
                }
                field("Planned Quantity"; Rec."Planned Quantity")
                {
                    ApplicationArea = All;
                }
                field("Swaping Sales Order"; Rec."Swaping Sales Order")
                {
                    ApplicationArea = All;
                }
                field("Swaping Sales Line No."; Rec."Swaping Sales Line No.")
                {
                    ApplicationArea = All;
                }
                field("Swaping Heat No."; Rec."Swaping Heat No.")
                {
                    ApplicationArea = All;
                }
                field("Swaping Prod. Ord No."; Rec."Swaping Prod. Ord No.")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }
}
