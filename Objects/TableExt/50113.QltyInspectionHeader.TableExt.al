tableextension 50113 "AT Qlty. Inspection Header" extends "Qlty. Inspection Header"
{
    fields
    {
        field(50100; "AT Despatch Advice No."; Code[20])
        {
            Caption = 'Despatch Advice No.';
            DataClassification = ToBeClassified;
        }
        field(50101; "AT Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            DataClassification = ToBeClassified;
            TableRelation = Customer;

            trigger OnValidate()
            var
                Customer: Record Customer;
            begin
                if Customer.Get("AT Customer No.") then
                    "AT Customer Name" := Customer.Name
                else
                    "AT Customer Name" := '';
            end;
        }
        field(50102; "AT Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
            DataClassification = ToBeClassified;
        }
        field(50103; "AT Sales Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
            DataClassification = ToBeClassified;
        }
        field(50104; "AT PO No."; Code[20])
        {
            Caption = 'PO No.';
            DataClassification = ToBeClassified;
        }
        field(50105; "AT Drawing No."; Code[20])
        {
            Caption = 'Drawing No.';
            DataClassification = ToBeClassified;
        }
        field(50106; "AT Grade"; Code[20])
        {
            Caption = 'Grade';
            DataClassification = ToBeClassified;
        }
        field(50107; "AT Standard"; Code[20])
        {
            Caption = 'Standard';
            DataClassification = ToBeClassified;
        }
        field(50108; "AT Created By"; Code[20])
        {
            Caption = 'Created By';
            DataClassification = ToBeClassified;
            TableRelation = Operator;
        }
        field(50109; "AT Approved By"; Code[20])
        {
            Caption = 'Approved By';
            DataClassification = ToBeClassified;
            TableRelation = Operator;
        }
    }
}
