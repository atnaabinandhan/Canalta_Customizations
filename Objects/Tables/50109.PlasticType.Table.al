table 50109 "AT Plastic material Type"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "AT Plastic Type"; code[30])
        {
            DataClassification = ToBeClassified;
            caption = 'Type of Plastic';
        }
        field(2; "AT Description"; text[100])
        {
            DataClassification = ToBeClassified;
            caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "AT Plastic Type")
        {
            Clustered = true;
        }
        key(key2; "AT Description", "AT Plastic Type") { }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "AT Plastic Type", "AT Description") { }
    }
}