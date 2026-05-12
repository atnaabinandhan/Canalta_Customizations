page 50120 "Posted Customer offering List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Customer Offering Entry Header";
    Caption = 'Posted Customer Offering Entry List';
    CardPageId = "Posted Customer Off Entry Card";
    Editable = false;
    SourceTableView = where(Posted = const(true));

    layout
    {
        area(Content)
        {
            repeater(Entries)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document number.';
                    Caption = 'Customer Offering No.';
                }

                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date.';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer name.';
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

    actions
    {
        area(Processing)
        {
            action(New)
            {
                ApplicationArea = All;
                Caption = 'New';
                Image = NewDocument;
                ToolTip = 'Create a new customer offering entry.';

                trigger OnAction()
                var
                    CustomerOffEntryHead: Record "Customer Offering Entry Header";
                begin
                    CustomerOffEntryHead.Init();
                    CustomerOffEntryHead.Insert(true);
                    Page.Run(Page::"Customer Offering Entry Card", CustomerOffEntryHead);
                end;
            }
        }
        area(Navigation)
        {
            action(Card)
            {
                ApplicationArea = All;
                Caption = 'Card';
                Image = EditLines;
                ShortCutKey = 'Return';
                ToolTip = 'Open the Customer Offering entry card.';

                trigger OnAction()
                begin
                    Page.Run(Page::"Customer Offering Entry Card", Rec);
                end;
            }
        }
    }
}