page 50134 "Pos Inward Delivery Note Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Delivery Note Header";
    Caption = 'Posted Inward Delivery Note';
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    SourceTableView = where("Document Type" = const(Inward), Posted = const(true));

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
                field("SCode"; Rec."Supplier Code")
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
                field("Vehicle No."; Rec."Vehicle No.")
                {
                    ApplicationArea = All;
                }
                field("Driver Name"; Rec."Driver Name")
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                }
            }
            part("Delivery Lines"; "Pos Inward Delivery Note Lines")
            {
                ApplicationArea = All;
                Caption = 'Delivery Note Lines';
                SubPageLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
            }
        }
    }
}
