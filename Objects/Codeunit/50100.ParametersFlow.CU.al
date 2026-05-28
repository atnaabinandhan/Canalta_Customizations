codeunit 50100 "Shipping Parameters Flow"
{
    Permissions = tabledata "Sales Invoice Header" = RMID;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSalesShptHeaderInsert, '', true, true)]
    local procedure UpdateSalesshipHDR(var SalesShptHeader: Record "Sales Shipment Header"; var TempWhseShptHeader: Record "Warehouse Shipment Header" temporary)
    begin
        SalesShptHeader."AT_Pre Carriage By" := TempWhseShptHeader."AT_Pre Carriage By";
        SalesShptHeader."AT_Place of Receipt" := TempWhseShptHeader."AT_Place of Receipt";
        SalesShptHeader."AT_Vessel/Flight No." := TempWhseShptHeader."AT_Vessel/Flight No.";
        SalesShptHeader."AT_Port of Loading" := TempWhseShptHeader."AT_Port of Loading";
        SalesShptHeader."AT_Port of Discharge" := TempWhseShptHeader."AT_Port of Discharge";
        SalesShptHeader."AT_Final Destination" := TempWhseShptHeader."AT_Final Destination";
        SalesShptHeader."AT_Marks & No." := TempWhseShptHeader."AT_Marks & No.";
        SalesShptHeader."AT_Container No." := TempWhseShptHeader."AT_Container No.";
        SalesShptHeader."AT_Consignee Short Address" := TempWhseShptHeader."AT_Consignee Short Address";
        SalesShptHeader."AT_Custom Invoice No." := TempWhseShptHeader."AT_Custom Invoice No.";
        SalesShptHeader."AT_Custom Invoice No." := TempWhseShptHeader."AT_Custom Invoice No.";
        SalesShptHeader.AT_Bank := TempWhseShptHeader.AT_Bank;
        SalesShptHeader."AT_Currency Exchange Rate" := TempWhseShptHeader."AT_Currency Exchange Rate";
        SalesShptHeader.AT_Remarks := TempWhseShptHeader.AT_Remarks;
        SalesShptHeader."AT_Other Comments" := TempWhseShptHeader."AT_Other Comments";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnBeforePostedWhseShptHeaderInsert, '', true, true)]
    local procedure PostedWhseHDRUpdate(var PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
        PostedWhseShipmentHeader."AT_Pre Carriage By" := WarehouseShipmentHeader."AT_Pre Carriage By";
        PostedWhseShipmentHeader."AT_Place of Receipt" := WarehouseShipmentHeader."AT_Place of Receipt";
        PostedWhseShipmentHeader."AT_Vessel/Flight No." := WarehouseShipmentHeader."AT_Vessel/Flight No.";
        PostedWhseShipmentHeader."AT_Port of Loading" := WarehouseShipmentHeader."AT_Port of Loading";
        PostedWhseShipmentHeader."AT_Port of Discharge" := WarehouseShipmentHeader."AT_Port of Discharge";
        PostedWhseShipmentHeader."AT_Final Destination" := WarehouseShipmentHeader."AT_Final Destination";
        PostedWhseShipmentHeader."AT_Marks & No." := WarehouseShipmentHeader."AT_Marks & No.";
        PostedWhseShipmentHeader."AT_Container No." := WarehouseShipmentHeader."AT_Container No.";
        PostedWhseShipmentHeader."AT_Consignee Short Address" := WarehouseShipmentHeader."AT_Consignee Short Address";
        PostedWhseShipmentHeader."AT_Custom Invoice No." := WarehouseShipmentHeader."AT_Custom Invoice No.";
        PostedWhseShipmentHeader."AT_Custom Invoice No." := WarehouseShipmentHeader."AT_Custom Invoice No.";
        PostedWhseShipmentHeader.AT_Bank := WarehouseShipmentHeader.AT_Bank;
        PostedWhseShipmentHeader."AT_Currency Exchange Rate" := WarehouseShipmentHeader."AT_Currency Exchange Rate";
        PostedWhseShipmentHeader.AT_Remarks := WarehouseShipmentHeader.AT_Remarks;
        PostedWhseShipmentHeader."AT_Other Comments" := WarehouseShipmentHeader."AT_Other Comments";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", OnBeforeTransferLineToSalesDoc, '', true, true)]
    //local procedure UpdateSalesInvHDR(var SalesInvHeader: Record "Sales Invoice Header"; SalesHeader: Record "Sales Header"; WhseShptHeader: Record "Warehouse Shipment Header")
    local procedure OnAfterSalesInvLineInsert(var SalesHeader: Record "Sales Header"; SalesShipmentHeader: Record "Sales Shipment Header")
    begin
        SalesHeader."AT_Pre Carriage By" := SalesShipmentHeader."AT_Pre Carriage By";
        SalesHeader."AT_Place of Receipt" := SalesShipmentHeader."AT_Place of Receipt";
        SalesHeader."AT_Vessel/Flight No." := SalesShipmentHeader."AT_Vessel/Flight No.";
        SalesHeader."AT_Port of Loading" := SalesShipmentHeader."AT_Port of Loading";
        SalesHeader."AT_Port of Discharge" := SalesShipmentHeader."AT_Port of Discharge";
        SalesHeader."AT_Final Destination" := SalesShipmentHeader."AT_Final Destination";
        SalesHeader."AT_Marks & No." := SalesShipmentHeader."AT_Marks & No.";
        SalesHeader."AT_Container No." := SalesShipmentHeader."AT_Container No.";
        SalesHeader."AT_Consignee Short Address" := SalesShipmentHeader."AT_Consignee Short Address";
        SalesHeader."AT_Custom Invoice No." := SalesShipmentHeader."AT_Custom Invoice No.";
        SalesHeader.AT_Bank := SalesShipmentHeader.AT_Bank;
        SalesHeader."AT_Currency Exchange Rate" := SalesShipmentHeader."AT_Currency Exchange Rate";
        SalesHeader.AT_Remarks := SalesShipmentHeader.AT_Remarks;
        SalesHeader."AT_Other Comments" := SalesShipmentHeader."AT_Other Comments";
        SalesHeader.Modify();

    end;


}