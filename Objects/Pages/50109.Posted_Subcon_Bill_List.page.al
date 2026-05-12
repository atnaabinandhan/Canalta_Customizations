page 50109 "Post. Subcontracting Bill List"
{
    Caption = 'Posted Subcontracting Bill Entries';
    PageType = List;
    SourceTable = "Subcontracting Bill Header";
    CardPageId = "Subcontracting Bill Card";
    UsageCategory = Lists;
    ApplicationArea = All;
    Editable = false;
    SourceTableView = where(Posted = const(true));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                }
                field("Process"; Rec."Process")
                {
                    ApplicationArea = All;
                }
                field("Contractor"; Rec."Contractor")
                {
                    ApplicationArea = All;
                }
                field("Contractor Name"; Rec."Contractor Name")
                {
                    ApplicationArea = All;
                }

            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Card)
            {
                ApplicationArea = All;
                Caption = 'Card';
                Image = EditLines;
                RunObject = page "Subcontracting Bill Card";
                RunPageLink = "No." = field("No.");
                ShortcutKey = 'Shift+F7';
            }
        }
    }
}