table 50106 "Customer Offering Entry Header"
{
    DataClassification = CustomerContent;
    Caption = 'Customer Offering Entry Header';

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Offering No.';
            Editable = false;
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    SalesSetup.Get();
                    NoSeriesMgt.TestManual(SalesSetup."Customer Offering Nos");
                    "No. Series" := '';
                end;
            end;
        }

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
            SalesSetup.TestField("Customer Offering Nos");
            "No." := NoSeriesMgt.GetNextNo(SalesSetup."Customer Offering Nos", WorkDate(), true);
        end;

        if Date = 0D then
            Date := WorkDate();
    end;

    trigger OnDelete()
    var
        CustomerOfferingLines: Record "Customer Offering Entry Line";
    begin
        CustomerOfferingLines.SetRange("Document No.", "No.");
        CustomerOfferingLines.DeleteAll(true);
    end;


}