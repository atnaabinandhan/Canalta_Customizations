table 50111 "Outward Delivery Purpose"
{
    DataClassification = ToBeClassified;
    LookupPageId = "Outward Delivery Purpose";

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;

        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Pk; Code)
        {
            Clustered = true;
        }
    }


}