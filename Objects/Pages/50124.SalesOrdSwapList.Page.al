page 50124 "AT Swap Sales Order"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Tasks;
    SourceTable = "AT Sales Oder Swap";
    Caption = 'Swap Sales Order';
    // Editable = false;
    SourceTableView = order(descending);
    InsertAllowed = false;
    DeleteAllowed = false;


    layout
    {

        area(Content)
        {
            field("Planned Sales Order No."; V_Planned_Sales_Ord)
            {
                ApplicationArea = all;
                AssistEdit = true;
                trigger OnValidate()
                begin
                    Clear(V_Planned_Sales_Ord);
                    Clear(v_PlannedQTY);
                    Clear(v_planned_sales_Line_No);
                    exit;
                end;

                trigger OnAssistEdit()
                var
                    RecSalesLine: Record "Sales Line";
                    Temp_Salesline: Record "Sales Line" temporary;
                    RecProdOrd: Record "Prod. Order Line";
                    Pg_salesline: Page "Sales Lines";
                    RecSwapedSalesLine: Record "AT Sales Oder Swap";
                begin
                    RecSalesLine.Reset();
                    RecSalesLine.SetRange("Document Type", RecSalesLine."Document Type"::Order);
                    RecSalesLine.SetFilter("Outstanding Quantity", '>%1', 0);
                    if RecSalesLine.FindSet() then
                        repeat
                            RecProdOrd.Reset();
                            RecProdOrd.SetRange("Sales Order No.", RecSalesLine."Document No.");
                            RecProdOrd.SetRange("Sales Order Line No.", RecSalesLine."Line No.");
                            RecProdOrd.SetRange(Status, RecProdOrd.Status::"Firm Planned");
                            if RecProdOrd.FindSet() then begin

                                RecProdOrd.Reset();
                                RecProdOrd.SetRange("Sales Order No.", RecSalesLine."Document No.");
                                RecProdOrd.SetRange("Sales Order Line No.", RecSalesLine."Line No.");
                                RecProdOrd.SetFilter(Status, '%1|%2', RecProdOrd.Status::Finished, RecProdOrd.Status::Released);
                                if not RecProdOrd.FindSet() then begin

                                    Temp_Salesline.init();
                                    Temp_Salesline := RecSalesLine;
                                    Temp_Salesline.Insert();
                                end;
                            end;
                        until RecSalesLine.Next() = 0;

                    Temp_Salesline.Reset();
                    if Temp_Salesline.FindSet() then
                        repeat
                            RecSalesLine."Document Type" := Temp_Salesline."Document Type"::Order;
                            RecSalesLine."Document No." := Temp_Salesline."Document No.";
                            RecSalesLine."Line No." := Temp_Salesline."Line No.";
                            if RecSalesLine.find('=') then
                                RecSalesLine.Mark(true);
                        until Temp_Salesline.Next() = 0;

                    RecSalesLine.MarkedOnly(true);

                    Pg_salesline.LookupMode := true;
                    Pg_salesline.SetTableView(RecSalesLine);

                    if Action::LookupOK = Pg_salesline.RunModal() then begin
                        Pg_salesline.GetRecord(RecSalesLine);

                        V_Planned_Sales_Ord := RecSalesLine."Document No.";
                        v_planned_sales_Line_No := RecSalesLine."Line No.";
                        v_PlannedQTY := RecSalesLine."Outstanding Quantity";
                    end;
                end;
            }
            field("Planned Sales Order Line No."; v_planned_sales_Line_No)
            { ApplicationArea = all; Editable = false; }

            field("Planned Quantity"; v_PlannedQTY)
            {
                ApplicationArea = all;

            }
            field("Swaping Sales Order No."; V_Swaping_Sales_Order)
            {
                ApplicationArea = all;

                trigger OnValidate()
                begin
                    Clear(V_Swaping_Sales_Order);
                    Clear(v_Swaping_Sales_Line_No);
                    exit;
                end;

                trigger OnLookup(var Text: Text): Boolean
                var
                    RecsalesLine: Record "Sales Line";
                    TempSalesline: Record "Sales Line" temporary;
                    RecItem: Record Item;
                    RecProdOrd: Record "Prod. Order Line";
                    RecIle: Record "Item Ledger Entry";
                    Pg_SalesLine: Page "Sales Lines";
                    V_Grade: Code[20];
                    RecSwapedSalesLine: Record "AT Sales Oder Swap";
                begin
                    if V_Planned_Sales_Ord = '' then begin
                        Message('Please select planned sales order first.');
                        exit;
                    end;

                    RecsalesLine.Reset();
                    if RecsalesLine.get(RecsalesLine."Document Type"::Order, V_Planned_Sales_Ord, v_planned_sales_Line_No) then
                        V_Grade := RecsalesLine.Grade;

                    RecsalesLine.Reset();
                    RecsalesLine.SetRange("Document Type", RecsalesLine."Document Type"::Order);
                    RecsalesLine.SetRange(Grade, V_Grade);
                    RecsalesLine.SetFilter("Outstanding Quantity", '>%1', 0);
                    if RecsalesLine.FindSet() then begin
                        RecItem.Reset();
                        if RecItem.get(RecsalesLine."No.") then;
                        repeat
                            RecProdOrd.Reset();
                            RecProdOrd.SetRange("Sales Order No.", RecsalesLine."Document No.");
                            RecProdOrd.SetRange("Sales Order Line No.", RecsalesLine."Line No.");
                            if RecProdOrd.FindSet() then
                                repeat
                                    RecIle.Reset();
                                    RecIle.SetRange("Document No.", RecProdOrd."Prod. Order No.");
                                    RecIle.SetRange("Item No.", RecProdOrd."Item No.");
                                    RecIle.SetRange("Lot No.", RecProdOrd."Heat No.");
                                    RecIle.SetRange("Location Code", RecItem."Default Prod. Location Code");
                                    RecIle.setfilter("Remaining Quantity", '>%1', 0);
                                    if RecIle.FindSet() then begin
                                        TempSalesline.init();
                                        TempSalesline := RecsalesLine;
                                        TempSalesline.Insert();
                                    end;
                                until RecProdOrd.Next() = 0;
                        until RecsalesLine.Next() = 0;
                    end;

                    RecsalesLine.Reset();
                    TempSalesline.Reset();
                    if TempSalesline.FindSet() then;
                    repeat
                        RecsalesLine."Document Type" := TempSalesline."Document Type"::Order;
                        RecsalesLine."Document No." := TempSalesline."Document No.";
                        RecsalesLine."Line No." := TempSalesline."Line No.";
                        if RecsalesLine.find('=') then
                            RecsalesLine.Mark(true);
                    until TempSalesline.Next() = 0;
                    RecsalesLine.MarkedOnly(true);

                    Pg_SalesLine.LookupMode := true;
                    Pg_SalesLine.SetTableView(RecsalesLine);

                    if Action::LookupOK = Pg_SalesLine.RunModal() then begin
                        Pg_SalesLine.GetRecord(RecsalesLine);

                        RecSwapedSalesLine.Reset();
                        RecSwapedSalesLine.SetRange("Swaping Sales Order", RecSalesLine."Document No.");
                        RecSwapedSalesLine.SetRange("Swaping Sales Line No.", RecSalesLine."Line No.");
                        RecSwapedSalesLine.SetRange("Reverse Swaped", false);
                        if RecSwapedSalesLine.FindSet() then begin
                            RecSwapedSalesLine.CalcSums("Planned Quantity");
                            if RecSwapedSalesLine."Planned Quantity" + v_PlannedQTY > RecSalesLine."Outstanding Quantity" then
                                Message('The Planning Quantity exceeds the available quantity for swaping. Available Quantity: %1', RecSalesLine."Outstanding Quantity" - RecSwapedSalesLine."Planned Quantity");
                            exit;
                        end;

                        if RecsalesLine."Outstanding Quantity" < v_PlannedQTY then begin
                            Message('Swaping Sales ordr quantity is less then planning Quantity. Order Quanity: %1', RecsalesLine."Outstanding Quantity");
                            exit;
                        end;
                        V_Swaping_Sales_Order := RecsalesLine."Document No.";
                        v_Swaping_Sales_Line_No := RecsalesLine."Line No.";
                    end;

                end;

            }
            field("Swaping Sales Line No."; v_Swaping_Sales_Line_No)
            {
                ApplicationArea = all;
                Editable = false;
            }

            repeater("Swaped Sales order List")
            {
                Editable = false;
                field("Planned Sales Order"; Rec."Planned Sales Order")
                {
                    ApplicationArea = all;
                }
                field("Planned Heat No."; Rec."Planned Heat No.") { ApplicationArea = all; }
                field("Planned Prod. Ord No."; Rec."Planned Prod. Ord No.") { ApplicationArea = all; }
                field("Planned Qty"; Rec."Planned Quantity") { applicationArea = all; }
                field("Swaping Sales Order"; Rec."Swaping Sales Order") { applicationArea = all; }

            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        area(Promoted)
        {
            actionref(Create_Swap_Orders; "Create Swap Order")
            {
                Visible = true;
            }
        }
        area(Navigation)
        {
            action("Create Swap Order")
            {
                ApplicationArea = all;
                trigger OnAction()
                var
                    RecSwapOrder: Record "AT Sales Oder Swap";
                    NextNo: Integer;
                    RecplannedSalesLine: Record "Sales Line";
                    RecSwapingSalesLine: Record "Sales Line";
                    RecProdOrd: Record "Prod. Order Line";
                begin
                    if RecplannedSalesLine.get(RecplannedSalesLine."Document Type"::Order, V_Planned_Sales_Ord, v_planned_sales_Line_No) then;
                    if RecSwapingSalesLine.get(RecSwapingSalesLine."Document Type"::Order, V_Swaping_Sales_Order, v_Swaping_Sales_Line_No) then;

                    RecSwapOrder.Reset();
                    if RecSwapOrder.FindLast() then
                        NextNo := RecSwapOrder."Sr No." + 1
                    else
                        NextNo := 1;

                    RecSwapOrder.Init();
                    RecSwapOrder.Validate("Sr No.", NextNo);
                    RecSwapOrder.Validate("Planned Sales Order", V_Planned_Sales_Ord);
                    RecSwapOrder.Validate("Planned Sales order Line No.", v_planned_sales_Line_No);
                    RecSwapOrder.Validate("Planned Quantity", v_PlannedQTY);
                    RecSwapOrder.Validate("Swaping Sales Order", V_Swaping_Sales_Order);
                    RecSwapOrder.Validate("Swaping Sales Line No.", v_Swaping_Sales_Line_No);

                    RecSwapOrder.Validate("Item No.", RecplannedSalesLine."No.");
                    RecSwapOrder.Validate(Grade, RecplannedSalesLine.Grade);

                    RecProdOrd.Reset();
                    RecProdOrd.SetRange("Sales Order No.", V_Planned_Sales_Ord);
                    RecProdOrd.SetRange("Sales Order Line No.", v_planned_sales_Line_No);
                    if RecProdOrd.FindSet() then;
                    RecSwapOrder.Validate("Planned Heat No.", RecProdOrd."Heat No.");
                    RecSwapOrder.Validate("Planned Prod. Ord No.", RecProdOrd."Prod. Order No.");

                    RecProdOrd.Reset();
                    RecProdOrd.SetRange("Sales Order No.", V_Swaping_Sales_Order);
                    RecProdOrd.SetRange("Sales Order Line No.", v_Swaping_Sales_Line_No);
                    if RecProdOrd.FindSet() then;

                    RecSwapOrder.Validate("Swaping Heat No.", RecProdOrd."Heat No.");
                    RecSwapOrder.Validate("Swaping Prod. Ord No.", RecProdOrd."Prod. Order No.");

                    RecSwapOrder.Insert();

                end;
            }
        }
    }
    var
        V_Planned_Sales_Ord: Code[20];
        v_planned_sales_Line_No: Integer;
        v_PlannedQTY: Decimal;
        V_Swaping_Sales_Order: Code[20];
        v_Swaping_Sales_Line_No: Integer;
}
