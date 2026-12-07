page 50127 "Outward Delivery Note Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Delivery Note Header";
    SourceTableView = where(Posted = const(false));
    Caption = 'Outward Delivery Note';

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
                    Editable = false;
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
                { ApplicationArea = all; }

                field("SCode"; Rec."Supplier Code")
                {
                    ApplicationArea = All;
                }

                field("Supplier Name"; Rec."Supplier Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field(Purpose; Rec.Purpose)
                {
                    ApplicationArea = All;
                }

                // field("Party DC No."; Rec."Party DC No.")
                // {
                //     ApplicationArea = All;
                // }

                // field("Party DC Date"; Rec."Party DC Date")
                // {
                //     ApplicationArea = All;
                // }

                field("Vehicle No."; Rec."Vehicle No.")
                {
                    ApplicationArea = All;
                }

                field("Driver Name"; Rec."Driver Name")
                {
                    ApplicationArea = All;
                }
            }

            part(DeliveryLines; "Outward Delivery Note Lines")
            {
                ApplicationArea = All;
                Caption = 'Delivery Note Lines';
                SubPageLink = "Document Type" = field("Document Type"), "Document No." = field("No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Post)
            {
                ApplicationArea = All;
                Caption = 'Post';
                ToolTip = 'Posts the outward delivery note.';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    RecDeliveryLine: Record "Delivery Note Line";
                begin
                    if Rec.Posted then
                        Error('This document is already posted.');

                    Rec.TestField("Supplier Code");

                    RecDeliveryLine.SetRange("Document Type", Rec."Document Type");
                    RecDeliveryLine.SetRange("Document No.", Rec."No.");
                    if RecDeliveryLine.FindSet() then begin
                        RecDeliveryLine.CalcSums(Quantity);
                        if RecDeliveryLine."Quantity" <= 0 then
                            Error('There is nothing to post');
                    end else
                        Error('there is nothing to post');

                    if Confirm('Do you want to post outward delivery note %1?', true, Rec."No.") then begin
                        Rec.Posted := true;
                        if Rec.Modify(true) then begin
                            RecDeliveryLine.ModifyAll(Posted, true);
                        end;
                        Message('Outward delivery note %1 has been posted.', Rec."No.");
                        // Page.Run(Page::"Outward Delivery Note List");
                    end;
                end;
            }
        }
    }

    var
        // GLSetup: Record "General Ledger Setup";
        DimValue: Record "Dimension Value";
        V_Department_value: code[20];

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        RecGL_Setup: Record "General Ledger Setup";
        NoSeries: Codeunit "No. Series";
    begin
        RecGL_Setup.Get();
        Rec."Document Type" := Rec."Document Type"::Outward;
        Rec."No." := NoSeries.GetNextNo(RecGL_Setup."Outward Delivery Note Nos");
    end;




    // local procedure LookupDepartment(var SelectedCode: Code[20]): Boolean
    // var
    //     GLSetup: Record "General Ledger Setup";
    //     DimValue: Record "Dimension Value";
    //     DimValuePage: Page "Dimension Values";
    // begin
    //     GLSetup.Get();

    //     if GLSetup."Department Dimension" = '' then
    //         Error('Department Dimension is not configured in General Ledger Setup.');

    //     DimValue.Reset();
    //     DimValue.SetRange("Dimension Code", GLSetup."Department Dimension");

    //     DimValuePage.SetTableView(DimValue);
    //     DimValuePage.LookupMode(true);

    //     if DimValuePage.RunModal() = Action::LookupOK then begin
    //         DimValuePage.GetRecord(DimValue);
    //         SelectedCode := DimValue.Code;
    //         exit(true);
    //     end;

    //     exit(false);
    // end;




    // var
    //     DeptNameTxt: Text;

    // local procedure ValidateDepartmentCode()
    // var
    //     GLSetup: Record "General Ledger Setup";
    //     DimValue: Record "Dimension Value";
    // begin
    //     if Rec."Dept Code" = '' then
    //         exit;

    //     GLSetup.Get();

    //     if GLSetup."Department Dimension" = '' then
    //         Error('Department Dimension is not configured in General Ledger Setup.');

    //     DimValue.Reset();
    //     DimValue.SetRange(
    //         "Dimension Code",
    //         GLSetup."Department Dimension");

    //     DimValue.SetRange(
    //         Code,
    //         Rec."Dept Code");

    //     if not DimValue.FindFirst() then
    //         Error(
    //             'Department Code %1 does not exist in Dimension %2.',
    //             Rec."Dept Code",
    //             GLSetup."Department Dimension");
    // end;
}