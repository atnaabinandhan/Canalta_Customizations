page 50115 "Posted Despatch Advice List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Despatch Advice Header";
    Caption = 'Posted Despatch Advice List';
    CardPageId = "Posted Despatch Advice Card";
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
                    Caption = 'Despacth Advice No.';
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
                ToolTip = 'Create a new despatch advice.';

                trigger OnAction()
                var
                    DespatchAdviceHeader: Record "Despatch Advice Header";
                begin
                    DespatchAdviceHeader.Init();
                    DespatchAdviceHeader.Insert(true);
                    Page.Run(Page::"Despatch Advice Card", DespatchAdviceHeader);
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
                ToolTip = 'Open the despatch advice card.';

                trigger OnAction()
                begin
                    Page.Run(Page::"Despatch Advice Card", Rec);
                end;
            }
        }
    }
}