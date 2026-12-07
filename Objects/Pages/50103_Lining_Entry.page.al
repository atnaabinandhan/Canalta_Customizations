page 50103 "AT Lining Entry Page"
{
    PageType = Card;
    UsageCategory = Administration;
    SourceTable = "AT Lining Entry";
    Caption = 'Lining Entry';


    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Date"; Rec."Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the lining entry.';
                }
                field("Running Line No."; Rec."Running Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the running line number.';
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Running Heating No."; Rec."Running Heating No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the running heating number.';
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the remarks for this entry.';
                }
                field("Routing No."; Rec."Routing No.")
                {

                    ToolTip = 'Specifies the routing number associated with this lining entry.';
                    Visible = false;
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
            }

        }


    }

    actions
    {
        area(Processing)
        {
            action(Routing)
            {
                Promoted = true;
                Caption = 'Select Routing';
                PromotedCategory = Process;
                ApplicationArea = All;
                Image = Route;
                trigger OnAction()
                var
                    RoutingLine: Record "Routing Line";
                    RoutingLinesList: Page "Routing Lines";
                    RecRoutLine: Record "Routing Line";
                    RecWorkcenter: Record "Work Center";
                begin
                    RecRoutLine.Reset();
                    RecRoutLine.SetRange(Type, RecRoutLine.Type::"Work Center");
                    if RecRoutLine.FindSet() then begin
                        repeat
                            RecWorkcenter.Reset();
                            RecWorkcenter.SetRange("No.", RecRoutLine."No.");
                            if RecWorkcenter.FindSet() then
                                if RecWorkcenter."Work Center Group Code" = 'MEL' then
                                    RecRoutLine.Mark(true)
                        until RecRoutLine.Next() = 0;
                        RecRoutLine.MarkedOnly(true);
                    end;

                    if Page.RunModal(Page::"Routing Lines Selection", RecRoutLine) = Action::LookupOK then begin
                        Rec.Validate("Routing No.", RecRoutLine."Routing No.");
                        //  Rec."Routing No." := RoutingLine."No.";
                        CurrPage.Update(true);
                        // Message('Routing No. %1 selected.', Rec."Routing No.");
                    end;
                end;
            }
        }
    }


    var
        myInt: Integer;
}