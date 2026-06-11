tableextension 50111 ItemExt extends Item
{
    fields
    {
        field(50130; "Active Drawing No."; Code[50])
        {
            Caption = 'Drawing No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Item Drawing"."Drawing No." where("Item No." = field("No."), Active = const(true)));
        }

        field(50131; "Active Revision No."; Code[50])
        {
            Caption = 'Revision No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Item Drawing"."Revision No." where("Item No." = field("No."), Active = const(true)));
        }
    }
}
