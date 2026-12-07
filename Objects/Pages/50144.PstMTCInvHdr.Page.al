page 50144 "Pst MTC Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Pst MTC Invoice Header";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Invoice No"; Rec."Invoice No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field(Product; Rec.Product)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("PO.No."; Rec."PO.No.")
                {
                    ApplicationArea = All;
                }

                field("TC No."; Rec."TC No.")
                {
                    ApplicationArea = All;
                }

                field("TC Head"; Rec."TC Head")
                {
                    ApplicationArea = All;

                }

                field(Standard; Rec.Standard)
                {
                    ApplicationArea = All;

                }

                field("T.C Grade & Standard"; Rec."T.C Grade & Standard")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Single Value"; Rec."Single Value")
                {
                    ApplicationArea = All;
                }

                field("Impact Avg"; Rec."Impact Avg")
                {
                    ApplicationArea = All;
                }

                field(HeatTreatment; Rec.HeatTreatment)
                {
                    ApplicationArea = All;
                }

                field(Hardness; Rec.Hardness)
                {
                    ApplicationArea = All;
                }

                field("Yield Proof"; Rec."Yield Proof")
                {
                    ApplicationArea = All;
                }

                field("Impact Value"; Rec."Impact Value")
                {
                    ApplicationArea = All;
                }

                field("State Of Delivery"; Rec."State Of Delivery")
                {
                    ApplicationArea = All;
                }

                field(Tested; Rec.Tested)
                {
                    ApplicationArea = All;
                }
                field("Invoice Line No."; Rec."Invoice Line No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }

            part(MTCLines; "Pst MTC Invoice Lines")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("Invoice No"), "Invoice Line No." = field("Invoice Line No.");
            }
        }
    }
    var
        StandardMaterial: Text[100];
}