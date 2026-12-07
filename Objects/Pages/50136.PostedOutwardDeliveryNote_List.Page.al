page 50136 "Pos Outward Delivery Note List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Delivery Note Header";
    CardPageId = "Pos Outward Delivery Note Card";
    Caption = 'Posted Outward Delivery Notes';
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    SourceTableView = where("Document Type" = const(Outward), Posted = const(true));

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("DC Date"; Rec."DC Date")
                {
                    ApplicationArea = All;
                }
                field("Dept Code"; Rec."Dept Code")
                {
                    ApplicationArea = All;
                }
                field("Dept Name"; Rec."Dept Name")
                {
                    ApplicationArea = All;
                }
                field("Supplier Code"; Rec."Supplier Code")
                {
                    ApplicationArea = All;
                }
                field("Supplier Name"; Rec."Supplier Name")
                {
                    ApplicationArea = All;
                }
                field(Purpose; Rec.Purpose)
                {
                    ApplicationArea = All;
                }
                field("Party DC No."; Rec."Party DC No.")
                {
                    ApplicationArea = All;
                }
                field("Party DC Date"; Rec."Party DC Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
