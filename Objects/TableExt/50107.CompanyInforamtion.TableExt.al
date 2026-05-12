tableextension 50107 CompanyInfoExt extends "Company Information"
{
    fields
    {
        field(50100; "CIN"; Text[200])
        {
            DataClassification = OrganizationIdentifiableInformation;
        }

        field(50101; "IEC Code"; Code[50])
        {
            DataClassification = OrganizationIdentifiableInformation;
        }

        field(50102; "Exporter Reference No."; Text[200])
        {
            DataClassification = OrganizationIdentifiableInformation;
        }
        //Added 280426 - Start ATNA_Sabarish
        field(50103; "AD Code"; Code[50])
        {
            DataClassification = OrganizationIdentifiableInformation;
        }
        field(50104; "Issued Date"; Date)
        {
            DataClassification = OrganizationIdentifiableInformation;
        }
        //Added 280426 - End ATNA_Sabarish
    }
}