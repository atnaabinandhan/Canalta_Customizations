tableextension 50108 CustomerTableExt extends Customer
{
    fields
    {
        // Add changes to table fields here
        field(50100; Spilt; Boolean)
        {
            Caption = 'Spilt / Non Spilt';
            DataClassification = ToBeClassified;
        }
    }


}