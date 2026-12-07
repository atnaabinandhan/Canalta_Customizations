page 50127 "Outward Delivery Note Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Delivery Note Header";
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
            }

            part(DeliveryLines; "Delivery Note Lines")
            {
                ApplicationArea = All;
                Caption = 'Delivery Note Lines';
                SubPageLink = "Document No." = field("No.");
            }
        }
    }
    var
        GLSetup: Record "General Ledger Setup";
        DimValue: Record "Dimension Value";
        V_Department_value: code[20];

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Document Type" := Rec."Document Type"::Outward;
    end;

    trigger OnAfterGetRecord()
    begin
        GLSetup.get();
        GLSetup.TestField("Department Dimension");

        V_Department_value := GLSetup."Department Dimension";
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


    local procedure UpdateDeptName()
    var

    begin
        GLSetup.Get();
        if GLSetup."Department Dimension" = '' then
            exit;
    end;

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