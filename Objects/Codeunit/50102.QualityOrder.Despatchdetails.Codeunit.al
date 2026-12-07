codeunit 50102 MyCodeunit
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Qlty. Inspection - Create", 'OnAfterCreateInspectionBeforeDialog', '', true, true)]
    local procedure OnAfterCreateInspectionBeforeDialog(var QltyInspectionHeader: Record "Qlty. Inspection Header")
    var
        RecDespatchEtyLine: Record "Despatch Advice Lines";
        RecDespatchHDR: Record "Despatch Advice Header";
        RecSalesOrdLn: Record "Sales Line";
    begin
        RecDespatchEtyLine.Reset();
        RecDespatchEtyLine.SetRange("Heat No.", QltyInspectionHeader."Source Lot No.");
        RecDespatchEtyLine.SetRange(Product, QltyInspectionHeader."Source Item No.");
        RecDespatchEtyLine.SetRange(Posted, false);
        if RecDespatchEtyLine.FindSet() then begin
            if RecDespatchHDR.Get(RecDespatchEtyLine."Document No.") then;
            if RecSalesOrdLn.get(RecSalesOrdLn."Document Type"::Order, RecDespatchEtyLine."Sales Order No.", RecDespatchEtyLine."Sales Order Line No.") then;
            QltyInspectionHeader."AT Despatch Advice No." := RecDespatchEtyLine."Document No.";
            QltyInspectionHeader."AT Customer No." := RecDespatchHDR."Customer No.";
            QltyInspectionHeader."AT Customer Name" := RecDespatchHDR."Customer Name";
            QltyInspectionHeader."AT Drawing No." := RecSalesOrdLn."Drawing No.";
            QltyInspectionHeader."AT Grade" := RecSalesOrdLn.Grade;
            QltyInspectionHeader."AT PO No." := RecDespatchEtyLine."O.A No.";
            QltyInspectionHeader."AT Sales Order No." := RecSalesOrdLn."Document No.";
            QltyInspectionHeader."AT Standard" := RecSalesOrdLn."Standard Material";
        end;

    end;
}