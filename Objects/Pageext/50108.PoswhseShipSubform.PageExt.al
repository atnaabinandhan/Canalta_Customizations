pageextension 50108 "Pos Whse Subform Ext" extends "Posted Whse. Shipment Subform"
{
    actions
    {

        addafter("Bin Contents List")
        {
            action("Packing List")
            {
                Caption = 'Packing List';
                ApplicationArea = all;
                Image = ListPage;
                // RunObject = page "Packing List";
                // RunPageLink = "Whse Shipment No" = field("No."), "Whse Shipment Line No." = field("Line No."), "Item No." = field("Item No.");
                Visible = ItemType;
                // RunPageMode = View;
                trigger OnAction()
                var
                    RecItem: Record Item;
                    RecPackListPage: Page "Packing List";
                    RecPackList: Record "Packing List Table";
                begin

                    if not RecItem.Get(Rec."Item No.") then
                        exit;

                    RecPackList.Reset();
                    RecPackList.SetRange("Whse Shipment No", Rec."Whse. Shipment No.");
                    RecPackList.SetRange("Whse Shipment Line No.", Rec."Whse Shipment Line No.");
                    RecPackList.SetRange("Item No.", Rec."Item No.");
                    if RecPackList.FindSet() then begin
                        RecPackListPage.SetTableView(RecPackList);
                        RecPackListPage.Editable(false);
                        RecPackListPage.Run();
                    end
                    else
                        Message('No packing list records found for this item.');

                end;

            }
        }


    }
    var
        ItemType: Boolean;


    trigger OnAfterGetCurrRecord()
    var
        RecItem: Record Item;
    begin
        RecItem.Reset();
        if RecItem.Get(Rec."Item No.") then
            if RecItem."Item Category Code" = 'Pack' then
                ItemType := false
            else
                ItemType := true;
    end;
}