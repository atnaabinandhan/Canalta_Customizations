table 50108 "Packing List Table"
{
    DataClassification = ToBeClassified;
    Caption = 'Packing List Table';


    fields
    {
        field(2; "Whse Shipment No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Whse Shipment Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Item No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Item."No.";
            Editable = false;
        }
        field(6; "Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                QuantityValidation(Rec."Whse Shipment No", Rec."Whse Shipment Line No.", Rec."Item No.");
            end;
        }
        field(7; "Length in Mtr"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Width in Mtr"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Height in Mtr"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Pallet/Box"; Text[100])
        {
            DataClassification = ToBeClassified;
            TableRelation = Item."No." where("Item Category Code" = CONST('Pack'));
            trigger OnValidate()
            var
                recItem: Record Item;
                RecIUM: Record "Item Unit of Measure";
            begin
                if recItem.Get("Pallet/Box") then begin
                    RecIUM.SetRange("Item No.", recItem."No.");
                    RecIUM.SetRange(Code, 'BOX');
                    if RecIUM.FindFirst() then begin
                        "Length in Mtr" := RecIUM.Length;
                        "Width in Mtr" := RecIUM.Width;
                        "Height in Mtr" := RecIUM.Height;
                    end;
                    "Net Weight in Kgs" := recItem."Net Weight";
                    "Gross Weight in Kgs" := recItem."Gross Weight";
                    "Packing Weight in Kgs" := recItem."Gross Weight" * Quantity;
                end;
            end;
        }
        field(11; "Packing Weight in Kgs"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12; "Net Weight in Kgs"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(13; "Gross Weight in Kgs"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(14; "Remarks"; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Pos Whse Shpt No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Box No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Type of Plastic"; text[30])
        {
            DataClassification = ToBeClassified;
            Tablerelation = "AT Plastic material Type"."AT Plastic Type";

            trigger OnLookup()
            var
                Materialpg: Page "AT Plastic Type";
                RecMaterial: Record "AT Plastic material Type";
            begin
                if RecMaterial.FindSet() then;
                Materialpg.LookupMode := true;
                Materialpg.SetTableView(RecMaterial);

                if Materialpg.RunModal() = Action::LookupOK then begin
                    RecMaterial.Reset();
                    Materialpg.GetRecord(RecMaterial);
                    Validate("Type of Plastic", RecMaterial."AT Plastic Type");
                end;

            end;
        }
        field(18; "Weight Of the PLastic"; decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0 : 2;
        }


    }

    keys
    {
        key(PK; "Whse Shipment No", "Whse Shipment Line No.", "Line No.")
        {
            Clustered = true;
        }
    }


    trigger OnInsert()
    var
        RecPackingList: Record "Packing List Table";

    begin

        TestField(Quantity);

        RecPackingList.Reset();
        RecPackingList.SetRange("Whse Shipment No", Rec."Whse Shipment No");
        if RecPackingList.FindLast() then
            Rec.Validate("Line No.", RecPackingList."Line No." + 1)
        else
            Rec.Validate("Line No.", 10000);

        QuantityValidation(Rec."Whse Shipment No", Rec."Whse Shipment Line No.", Rec."Item No.");
    end;

    trigger OnModify()
    begin
        QuantityValidation(Rec."Whse Shipment No", Rec."Whse Shipment Line No.", Rec."Item No.");
    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;


    procedure QuantityValidation(SSNo: Code[20]; SSLineNo: Integer; ItemNo: Code[20])
    var
        WhseShipmentLine: Record "Warehouse Shipment Line";
        PackingList: Record "Packing List Table";

    begin
        Clear(ShipmentQty);
        WhseShipmentLine.Reset();
        WhseShipmentLine.SetRange("No.", SSNo);
        WhseShipmentLine.SetRange("Line No.", SSLineNo);
        WhseShipmentLine.SetRange("Item No.", ItemNo);
        if WhseShipmentLine.FindSet() then begin
            ShipmentQty := WhseShipmentLine.Quantity;

            PackingList.Reset();
            PackingList.SetCurrentKey("Line No.");
            PackingList.SetRange("Whse Shipment No", WhseShipmentLine."No.");
            PackingList.SetRange("Whse Shipment Line No.", WhseShipmentLine."Line No.");
            if PackingList.FindSet() then begin
                repeat
                    TotalQuantity := TotalQuantity + PackingList.Quantity;
                until PackingList.Next() = 0;
            end;

            //whse 10 < pk 12
            if (ShipmentQty < TotalQuantity) then begin
                Error('Total quantity in the packing list exceeds Quantity for Warehouse Shipment No. %1, Warehouse Shipment Line No. %2', WhseShipmentLine."No.", WhseShipmentLine."Line No.");
            end;
        end;
    end;



    var
        ShipmentQty: Decimal;
        TotalQuantity: Decimal;
}