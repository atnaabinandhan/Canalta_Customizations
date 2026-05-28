page 50123 "AT Plastic Type"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "AT Plastic material Type";
    Caption = 'Plastic material Type';


    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Plastic Type"; Rec."AT Plastic Type")
                {
                    ApplicationArea = all;
                    caption = 'Type of Plastic';
                }
                field("Description"; Rec."AT Description")
                {
                    ApplicationArea = all;
                    caption = 'Description';
                }
            }
        }

    }


}
