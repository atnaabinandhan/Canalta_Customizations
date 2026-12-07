table 50112 "Delivery Note Header"
{
    Caption = 'Delivery Note Header';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
        }

        field(2; "DC Date"; Date)
        {
            Caption = 'DC Date';
        }

        field(3; "Dept Code"; Code[20])
        {
            Caption = 'Dept Code';

            trigger OnLookup()
            var
                GL_setup: Record "General Ledger Setup";
                Dimension_Vsalues: Record "Dimension Value";
                Dimensio_Pg: Page "Dimension Values";
            begin
                GL_setup.get();
                GL_setup.TestField("Department Dimension");

                Dimension_Vsalues.Reset();
                Dimension_Vsalues.SetRange("Dimension Code", GL_setup."Department Dimension");

                Dimensio_Pg.LookupMode := true;
                Dimensio_Pg.SetTableView(Dimension_Vsalues);

                if Dimensio_Pg.RunModal() = Action::LookupOK then begin
                    Dimensio_Pg.GetRecord(Dimension_Vsalues);
                    "Dept Code" := Dimension_Vsalues.Code;
                    "Dept Name" := Dimension_Vsalues.Name;
                end;

            end;

            trigger OnValidate()
            var
                GL_Setup: Record "General Ledger Setup";
                Dim_Values: Record "Dimension Value";
            begin
                if "Dept Code" = '' then
                    Clear("Dept Name");
                GL_Setup.get;
                GL_Setup.TestField("Department Dimension");
                Dim_Values.SetRange("Dimension Code", GL_Setup."Department Dimension");

                Dim_Values.TestField(Code, "Dept Code");
            end;

        }

        field(4; "Dept Name"; Text[100])
        {
            Caption = 'Dept Name';

            Editable = false;
        }

        field(5; "Supplier Code"; Code[20])
        {
            Caption = 'Supplier Code';
            TableRelation = Vendor."No.";
            trigger OnValidate()
            var
                VendorRec: Record Vendor;
            begin
                if VendorRec.Get("Supplier Code") then begin
                    "Supplier Name" := VendorRec.Name;
                end else
                    Clear("Supplier Name");

            end;
        }

        field(6; "Supplier Name"; Text[100])
        {
            Caption = 'Supplier Name';
            Editable = false;
        }

        field(7; Purpose; Code[20])
        {
            Caption = 'Purpose';
            TableRelation = "Outward Delivery Purpose".Code;
        }

        field(8; "Party DC No."; Text[100]) { }
        field(9; "Party DC Date"; Date) { }
        field(10; "Vehicle No."; Text[100]) { }
        field(11; "Driver Name"; Text[50]) { }

        field(12; Posted; Boolean)
        {
            Caption = 'Posted';
            Editable = false;
        }
        field(13; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionMembers = "",Inward,Outward;
        }

    }

    keys
    {
        key(PK; "Document Type", "No.")
        {
            Clustered = true;
        }
    }

}