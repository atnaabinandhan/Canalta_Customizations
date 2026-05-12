pageextension 50109 "Whse shipment" extends "Whse. Shipment Subform"
{


    actions
    {
        addafter("&Bin Contents List")
        {
            action("Packing List")
            {
                Caption = 'Packing List';
                ApplicationArea = all;
                Image = ListPage;
                RunObject = page "Packing List";
                RunPageLink = "Whse Shipment No" = field("No."), "Whse Shipment Line No." = field("Line No."), "Item No." = field("Item No.");
                Visible = ItemType;
                // trigger OnAction()
                // var
                //     RecItem: Record Item;
                //     RecPackListPage: Page "Packing List";
                //     RecPackList: Record "Packing List Table";
                // begin

                //     if not RecItem.Get(Rec."Item No.") then
                //         exit;

                //     if RecItem."Item Category Code" = 'Pack' then begin
                //         Message('Packing list is only available for items with category code ''Pack''.');
                //         exit;
                //     end;
                //     RecPackList.Reset();
                //     RecPackList.SetRange("Whse Shipment No", Rec."No.");
                //     RecPackList.SetRange("Whse Shipment Line No.", Rec."Line No.");
                //     RecPackList.SetRange("Item No.", Rec."Item No.");
                //     if RecPackList.FindSet() then begin
                //         RecPackListPage.SetTableView(RecPackList);
                //         RecPackListPage.Editable(false);
                //         RecPackListPage.Run();
                //     end;

                // end;

            }



        }
    }
    var
        ItemType: Boolean;

    trigger OnAfterGetCurrRecord()
    var
        recItem: Record Item;
    begin
        if recItem.get(Rec."Item No.") then begin
            if recItem."Item Category Code" = 'pack' then
                ItemType := false
            else
                ItemType := true;
        end;
    end;
}