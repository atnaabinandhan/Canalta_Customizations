tableextension 50112 "AT Spl Req Journal Line Ext" extends "Spl Req Journal Line"
{
    fields
    {
        field(50100; Dispatched; Boolean)
        {
            Caption = 'Dispatched';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50101; "Operation No."; code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Special Requirement Journal"."Operation No." where("Line No." = field("Line No.")));
        }
        field(50102; "Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }

    trigger OnInsert()
    var
        RecSplJnl: Record "Special Requirement Journal";
    begin
        RecSplJnl.Reset();
        RecSplJnl.SetRange("Line No.", Rec."Line No.");
        if RecSplJnl.FindSet() then begin
            Description := RecSplJnl.Description;
        end;
    end;
}
