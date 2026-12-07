page 50145 "Pst MTC Invoice Lines"
{
    PageType = ListPart;
    ApplicationArea = All;
    SourceTable = "Pst MTC Invoice Line";
    AutoSplitKey = true;
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }

                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Invoice Line No."; Rec."Invoice Line No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }

                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}