table 50104 "Despatch Advice Header"
{
    DataClassification = CustomerContent;
    Caption = 'Despatch Advice Header';

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Despatch Advice No.';
            Editable = false;
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    SalesSetup.Get();
                    NoSeriesMgt.TestManual(SalesSetup."Despatch Advice Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        // field(2; "Despatch Advice No."; Code[20])
        // {
        //     DataClassification = CustomerContent;
        //     Caption = 'Despatch Advice No.';
        // }
        field(2; Date; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date';
        }
        field(3; "Customer No."; code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Customer."No.";

            trigger OnValidate()
            var
                RecCust: Record Customer;
            begin
                RecCust.Reset();
                if RecCust.Get("Customer No.") then
                    "Customer Name" := RecCust.Name
                else
                    "Customer Name" := '';
            end;

        }
        field(4; "Customer Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Name';
            Editable = false;
        }
        field(5; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(6; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "Despatch Advice";
            Editable = false;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

    var
        SalesSetup: Record "Sales & Receivables Setup";
        NoSeriesMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
        if "No." = '' then begin
            SalesSetup.Get();
            SalesSetup.TestField("Despatch Advice Nos.");
            "No." := NoSeriesMgt.GetNextNo(SalesSetup."Despatch Advice Nos.", WorkDate(), true);
        end;

        if Date = 0D then
            Date := WorkDate();


    end;

    trigger OnDelete()
    var
        DespatchAdviceLines: Record "Despatch Advice Lines";
    begin
        DespatchAdviceLines.SetRange("Document No.", "No.");
        DespatchAdviceLines.DeleteAll(true);
    end;

    // procedure AssistEdit(OldDespatchAdviceHeader: Record "Despatch Advice Header"): Boolean
    // var
    //     DespatchAdviceHeader: Record "Despatch Advice Header";
    //     NoSeriesManagement: Codeunit "No. Series";
    // begin
    //     DespatchAdviceHeader := Rec;
    //     SalesSetup.Get();
    //     SalesSetup.TestField("Despatch Advice Nos.");

    //     if NoSeriesManagement.LookupRelatedNoSeries(SalesSetup."Despatch Advice Nos.", OldDespatchAdviceHeader."No. Series", "No. Series") then begin
    //         DespatchAdviceHeader."No." := NoSeriesManagement.GetNextNo("No. Series", WorkDate(), true);
    //         DespatchAdviceHeader."No. Series" := "No. Series";
    //         Rec := DespatchAdviceHeader;
    //         exit(true);
    //     end;
    // end;
}