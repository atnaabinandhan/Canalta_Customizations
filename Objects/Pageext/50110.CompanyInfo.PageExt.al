pageextension 50115 CompanyInfoPageExt extends "Company Information"
{
    layout
    {
        addafter(Name)
        {
            field("Name 2"; Rec."Name 2") { ApplicationArea = all; }
        }
        addafter("P.A.N. No.")
        {
            field("CIN"; Rec."CIN")
            {
                ApplicationArea = All;
            }

            field("IEC Code"; Rec."IEC Code")
            {
                ApplicationArea = All;
            }

            field("Exporter Reference No."; Rec."Exporter Reference No.")
            {
                ApplicationArea = All;
            }
            field("AD Code"; Rec."AD Code")
            {
                ApplicationArea = All;
                Caption = 'AD Code';
            }
            field("Issued Date"; Rec."Issued Date")
            {
                ApplicationArea = All;
                Caption = 'Issued Date';
            }
        }
    }
}