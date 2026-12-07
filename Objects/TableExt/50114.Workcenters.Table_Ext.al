tableextension 50114 "Workcenters" extends "Work Center"
{
    fields
    {
        field(50100; "Template Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Qlty. Inspection Template Hdr.";
        }
    }


}