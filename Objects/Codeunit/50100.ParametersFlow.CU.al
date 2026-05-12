codeunit 50100 "Shipping Parameters Flow"
{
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforeSalesInvHeaderInsert, '', true, true)]
    local procedure UpdateSalesInvHDR(var SalesInvHeader: Record "Sales Invoice Header"; SalesHeader: Record "Sales Header"; WhseShptHeader: Record "Warehouse Shipment Header")
    begin
        SalesInvHeader."AT_Pre Carriage By" := WhseShptHeader."AT_Pre Carriage By";
        SalesInvHeader."AT_Place of Receipt" := WhseShptHeader."AT_Place of Receipt";
        SalesInvHeader."AT_Vessel/Flight No." := WhseShptHeader."AT_Vessel/Flight No.";
        SalesInvHeader."AT_Port of Loading" := WhseShptHeader."AT_Port of Loading";
        SalesInvHeader."AT_Port of Discharge" := WhseShptHeader."AT_Port of Discharge";
        SalesInvHeader."AT_Final Destination" := WhseShptHeader."AT_Final Destination";
        SalesInvHeader."AT_Marks & No." := WhseShptHeader."AT_Marks & No.";
        SalesInvHeader."AT_Container No." := WhseShptHeader."AT_Container No.";
        SalesInvHeader."AT_Consignee Short Address" := WhseShptHeader."AT_Consignee Short Address";
        SalesInvHeader."AT_Custom Invoice No." := WhseShptHeader."AT_Custom Invoice No.";
        SalesInvHeader."AT_Custom Invoice No." := WhseShptHeader."AT_Custom Invoice No.";
        SalesInvHeader.AT_Bank := WhseShptHeader.AT_Bank;
        SalesInvHeader."AT_Currency Exchange Rate" := WhseShptHeader."AT_Currency Exchange Rate";
        SalesInvHeader.AT_Remarks := WhseShptHeader.AT_Remarks;
        SalesInvHeader."AT_Other Comments" := WhseShptHeader."AT_Other Comments";
        SalesInvHeader.Endorsement := SalesHeader.Endorsement;
    end;

}