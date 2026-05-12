table 50100 "Subcontracting Bill Header"
{
    Caption = 'Subcontracting Bill Header';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;
            Editable = false;

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    GetPurchSetup();
                    cuNoSeries.TestManual(recPurchSetup.SubconBillNos);
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Document Date"; Date)
        {
            Caption = 'Date';
            DataClassification = CustomerContent;
        }
        field(3; "Process"; Code[20])
        {
            Caption = 'Process';
            TableRelation = "Work Center";
            DataClassification = CustomerContent;
        }
        field(4; "Contractor"; Code[20])
        {
            Caption = 'Contractor';
            TableRelation = Vendor;
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                Vendor: Record Vendor;
            begin
                if Vendor.Get("Contractor") then
                    "Contractor Name" := Vendor.Name;
            end;
        }
        field(5; "Contractor Name"; Text[100])
        {
            Caption = 'Contractor Name';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(6; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(7; "Posted"; Boolean)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(8; "Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }

    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

    var
        cuNoSeries: Codeunit "No. Series";
        recPurchSetup: Record "Purchases & Payables Setup";

    trigger OnInsert()
    begin
        GetPurchSetup();
        if recPurchSetup.SubconBillNos = '' then
            Error('Purchase Indent Nos. must be specified in Purchases & Payables Setup.');

        if "No." = '' then begin
            "No. Series" := recPurchSetup.SubconBillNos;
            "No." := cuNoSeries.GetNextNo("No. Series", "Document Date");
        end;

        if "Document Date" = 0D then
            "Document Date" := WorkDate();
    end;

    local procedure GetPurchSetup()
    begin
        if not recPurchSetup.Get() then
            recPurchSetup.Init();
    end;



    // procedure UpdateSubconLines()
    // var
    //     RecProdOrd: Record "Prod. Order Line";
    //     RecSubconLine: Record "Subcontracting Bill Line";
    //     LineNo: Integer;
    //     RecItemDrwaing: Record "Item Drawing";
    //     Recsalesline: Record "Sales Line";
    //     RecSalesHeader: Record "Sales Header";
    //     RecPostSudbconLine: Record "Subcontracting Bill Line";
    // begin
    //     RecProdOrd.Reset();
    //     RecProdOrd.SetRange("Heat No.", "Heat No.");
    //     RecProdOrd.SetRange(Status, RecProdOrd.Status::Released);
    //     if RecProdOrd.FindSet() then begin
    //         RecSubconLine.Reset();
    //         RecSubconLine.SetRange("Document No.", "No.");
    //         if RecSubconLine.FindSet() then
    //             RecSubconLine.DeleteAll();
    //         repeat

    //             RecSubconLine.Reset();
    //             RecSubconLine.SetRange("Document No.", "No.");
    //             if RecSubconLine.FindLast() then
    //                 LineNo := RecSubconLine."Line No." + 10000
    //             else
    //                 LineNo := 10000;

    //             RecSubconLine.Reset();
    //             RecSubconLine.Init();
    //             RecSubconLine."Document No." := "No.";
    //             RecSubconLine."Line No." := LineNo;
    //             RecSubconLine."Product Code" := RecProdOrd."Item No.";
    //             RecSubconLine."Product Name" := RecProdOrd.Description;
    //             RecSubconLine."Pour QTY" := RecProdOrd."Finished Quantity";
    //             RecSubconLine."Prod. Ord No." := RecProdOrd."Prod. Order No.";
    //             RecSubconLine."Prod. Ord Line No." := RecProdOrd."Line No.";


    //             RecSalesHeader.Reset();
    //             RecSalesHeader.SetRange("No.", RecProdOrd."Sales Order No.");
    //             if RecSalesHeader.FindSet() then begin
    //                 RecSubconLine."PO No." := RecSalesHeader."External Document No.";
    //             end;

    //             RecSalesLine.Reset();
    //             RecSalesLine.SetRange("Document No.", RecProdOrd."Sales Order No.");
    //             RecSalesLine.SetRange("Line No.", RecProdOrd."Sales Order Line No.");
    //             if RecSalesLine.FindSet() then begin
    //                 RecSubconLine."SL No." := RecSalesLine."PO S.No.";
    //             end;
    //             RecItemDrwaing.Reset();
    //             RecItemDrwaing.SetRange("Item No.", RecProdOrd."Item No.");
    //             RecItemDrwaing.SetRange(Active, true);
    //             if RecItemDrwaing.FindSet() then begin
    //                 RecSubconLine."Unit Weight" := RecItemDrwaing."Cast Weight (KG)";
    //             end;

    //             RecPostSudbconLine.Reset();
    //             RecPostSudbconLine.SetRange(Posted, true);
    //             RecPostSudbconLine.SetRange("Prod. Ord No.", RecProdOrd."Prod. Order No.");
    //             RecPostSudbconLine.SetRange("Prod. Ord Line No.", RecProdOrd."Line No.");
    //             if RecPostSudbconLine.FindSet() then begin
    //                 RecPostSudbconLine.CalcSums("Send QTY");
    //             end;
    //             RecSubconLine."Balance QTY" := RecSubconLine."Pour QTY" - RecPostSudbconLine."Send QTY";
    //             RecSubconLine.Insert();
    //         until RecProdOrd.Next() = 0;
    //     end;
    // end;

}