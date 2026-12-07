page 50129 "Inward Delivery Note Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Delivery Note Header";
    Caption = 'Inward Delivery Note';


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
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SelectedCode: Code[20];
                    begin
                        if LookupDepartment(SelectedCode) then begin
                            Text := SelectedCode;
                            exit(true);
                        end;
                        exit(false);
                    end;

                    trigger OnValidate()
                    begin

                        UpdateDeptName();
                        ValidateDepartmentCode();
                    end;
                }

                field("Dept Name"; DeptNameTxt)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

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
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Document Type" := Rec."Document Type"::Inward;

    end;

    trigger OnAfterGetRecord()
    begin
        UpdateDeptName();
    end;


    local procedure LookupDepartment(var SelectedCode: Code[20]): Boolean
    var
        GLSetup: Record "General Ledger Setup";
        DimValue: Record "Dimension Value";
        DimValuePage: Page "Dimension Values";
    begin
        GLSetup.Get();

        if GLSetup."Department Dimension" = '' then
            Error('Department Dimension is not configured in General Ledger Setup.');

        DimValue.Reset();
        DimValue.SetRange("Dimension Code", GLSetup."Department Dimension");

        DimValuePage.SetTableView(DimValue);
        DimValuePage.LookupMode(true);

        if DimValuePage.RunModal() = Action::LookupOK then begin
            DimValuePage.GetRecord(DimValue);
            SelectedCode := DimValue.Code;
            exit(true);
        end;

        exit(false);
    end;


    local procedure UpdateDeptName()
    var
        GLSetup: Record "General Ledger Setup";
        DimValue: Record "Dimension Value";
    begin
        DeptNameTxt := '';

        if Rec."Dept Code" = '' then
            exit;

        GLSetup.Get();
        if GLSetup."Department Dimension" = '' then
            exit;

        if DimValue.Get(GLSetup."Department Dimension", Rec."Dept Code") then
            DeptNameTxt := DimValue.Name;
    end;

    local procedure ValidateDepartmentCode()
    var
        GLSetup: Record "General Ledger Setup";
        DimValue: Record "Dimension Value";
    begin
        if Rec."Dept Code" = '' then
            exit;

        GLSetup.Get();

        if GLSetup."Department Dimension" = '' then
            Error('Department Dimension is not configured in General Ledger Setup.');

        DimValue.Reset();
        DimValue.SetRange(
            "Dimension Code",
            GLSetup."Department Dimension");

        DimValue.SetRange(
            Code,
            Rec."Dept Code");

        if not DimValue.FindFirst() then
            Error(
                'Department Code %1 does not exist in Dimension %2.',
                Rec."Dept Code",
                GLSetup."Department Dimension");
    end;

    var
        DeptNameTxt: Text;

}
