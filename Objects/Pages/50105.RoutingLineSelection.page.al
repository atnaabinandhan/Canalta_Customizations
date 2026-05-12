page 50105 "Routing Lines Selection"
{
    PageType = List;
    ApplicationArea = All;
    SourceTable = "Routing Line";
    Caption = 'Select Routing Line';
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Routing No."; Rec."Routing No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Routing Number';
                }
                field("Operation No."; Rec."Operation No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Operation Number';
                }
                field("Work Center No."; Rec."Work Center No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Work Center Number';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    ToolTip = 'Type';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Description';
                }
                field("Setup Time"; Rec."Setup Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Setup Time';
                }
            }
        }
    }
}