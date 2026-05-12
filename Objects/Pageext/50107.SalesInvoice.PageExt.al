pageextension 50107 "Sales Inv Ext" extends "Sales Invoice"
{
    layout
    {
        addafter(Status)
        {
            field("Endorsement"; Rec."Endorsement")
            {
                ApplicationArea = All;
            }
        }
        // Add changes to page layout here
        // addbefore("Invoice Details")
        // {
        //     group(Parameters)
        //     {
        //         Caption = 'Shipment Parameters';

        //         field("Pre Carriage By"; Rec."AT_Pre Carriage By")
        //         {
        //             ApplicationArea = Warehouse;
        //             ToolTip = 'Specifies the mode of pre-carriage transport.';
        //         }
        //         field("Place of Receipt"; Rec."AT_Place of Receipt")
        //         {
        //             ApplicationArea = Warehouse;
        //             ToolTip = 'Specifies the place of receipt by pre-carrier.';
        //         }
        //         field("Vessel/Flight No."; Rec."AT_Vessel/Flight No.")
        //         {
        //             ApplicationArea = Warehouse;
        //             ToolTip = 'Specifies the vessel or flight number.';
        //         }
        //         field("Port of Loading"; Rec."AT_Port of Loading")
        //         {
        //             ApplicationArea = Warehouse;
        //             ToolTip = 'Specifies the port of loading.';
        //         }
        //         field("Port of Discharge"; Rec."AT_Port of Discharge")
        //         {
        //             ApplicationArea = Warehouse;
        //             ToolTip = 'Specifies the port of discharge.';
        //         }
        //         field("Final Destination"; Rec."AT_Final Destination")
        //         {
        //             ApplicationArea = Warehouse;
        //             ToolTip = 'Specifies the final destination.';
        //         }
        //         field("Marks & No."; Rec."AT_Marks & No.")
        //         {
        //             ApplicationArea = Warehouse;
        //             ToolTip = 'Specifies the marks and numbers on the shipment.';
        //         }
        //         field("Container No."; Rec."AT_Container No.")
        //         {
        //             ApplicationArea = Warehouse;
        //             ToolTip = 'Specifies the container number.';
        //         }
        //         field("Consignee Short Address"; Rec."AT_Consignee Short Address")
        //         {
        //             ApplicationArea = Warehouse;
        //             ToolTip = 'Specifies the consignee short address.';
        //             MultiLine = true;
        //         }
        //         field("Custom Invoice Date"; Rec."AT_Custom Invoice Date")
        //         {
        //             ApplicationArea = Warehouse;
        //             ToolTip = 'Specifies the custom invoice date.';
        //         }
        //         field("Custom Invoice No."; Rec."AT_Custom Invoice No.")
        //         {
        //             ApplicationArea = Warehouse;
        //             ToolTip = 'Specifies the custom invoice number.';
        //         }
        //         field("Bank"; Rec."AT_Bank")
        //         {
        //             ApplicationArea = Warehouse;
        //             ToolTip = 'Specifies the bank account code.';
        //         }
        //         field("Currency Exchange Rate"; Rec."AT_Currency Exchange Rate")
        //         {
        //             ApplicationArea = Warehouse;
        //             ToolTip = 'Specifies the currency exchange rate.';
        //         }
        //         group("Additional Information")
        //         {
        //             Caption = 'Additional Information';

        //             field("Remarks"; Rec."AT_Remarks")
        //             {
        //                 ApplicationArea = Warehouse;
        //                 ToolTip = 'Specifies remarks for the shipment.';
        //                 MultiLine = true;
        //             }
        //             field("Other Comments"; Rec."AT_Other Comments")
        //             {
        //                 ApplicationArea = Warehouse;
        //                 ToolTip = 'Specifies other comments for the shipment.';
        //                 MultiLine = true;
        //             }
        //         }
        //     }


    }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;
}