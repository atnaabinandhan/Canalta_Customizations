page 50104 "AT Lining Entry List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "AT Lining Entry";
    CardPageId = "AT Lining Entry page";
    Caption = 'Lining Entry List';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Routing No."; Rec."Routing No.")
                {
                    Caption = 'Routing No.';
                    ApplicationArea = All;
                }
                field(Date; Rec.Date)
                {
                    Caption = 'Date';
                    ApplicationArea = All;
                }
                field("Running Line No."; Rec."Running Line No.")
                {
                    Caption = 'Running Line No.';
                    ApplicationArea = All;
                }
                field("Running Heating No."; Rec."Running Heating No.")
                {
                    Caption = 'Running Heating No.';
                    ApplicationArea = All;
                }
                field(Remarks; Rec.Remarks)
                {
                    Caption = 'Remarks';
                    ApplicationArea = All;
                }

            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }
}