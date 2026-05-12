tableextension 50106 "Sales header Ext" extends "Sales Header"
{
    fields
    {
        field(50115; "Endorsement"; Option)
        {
            Caption = 'Endorsement';
            OptionMembers = " ","SUPPLY MEANT FOR EXPORT ON PAYMENT OF IGST","EXPORT UNDER-GST-LUT REF NO: AD3303250298543 / 08/03/2025";
            OptionCaption = ' ,SUPPLY MEANT FOR EXPORT ON PAYMENT OF IGST,EXPORT UNDER-GST-LUT REF NO: AD3303250298543 / 08/03/2025';
            DataClassification = CustomerContent;
        }
        // field(50100; "AT_Pre Carriage By"; Option)
        // {
        //     Caption = 'Pre Carriage By';
        //     OptionMembers = " ","Road","Rail","Air","Sea";
        //     OptionCaption = ' ,Road,Rail,Air,Sea';
        //     DataClassification = CustomerContent;
        // }
        // field(50101; "AT_Place of Receipt"; Text[100])
        // {
        //     Caption = 'Place of Receipt by Pre Carrier';
        //     DataClassification = CustomerContent;
        // }
        // field(50102; "AT_Vessel/Flight No."; Text[100])
        // {
        //     Caption = 'Vessel/Flight No.';
        //     DataClassification = CustomerContent;
        // }
        // field(50103; "AT_Port of Loading"; Code[20])
        // {
        //     Caption = 'Port of Loading';
        //     DataClassification = CustomerContent;
        // }
        // field(50104; "AT_Port of Discharge"; Code[20])
        // {
        //     Caption = 'Port of Discharge';
        //     DataClassification = CustomerContent;
        // }
        // field(50105; "AT_Final Destination"; Code[50])
        // {
        //     Caption = 'Final Destination';
        //     DataClassification = CustomerContent;
        // }
        // field(50106; "AT_Marks & No."; Text[100])
        // {
        //     Caption = 'Marks & No.';
        //     DataClassification = CustomerContent;
        // }
        // field(50107; "AT_Container No."; Text[100])
        // {
        //     Caption = 'Container No.';
        //     DataClassification = CustomerContent;
        // }
        // field(50108; "AT_Consignee Short Address"; Text[250])
        // {
        //     Caption = 'Consignee Short Address';
        //     DataClassification = CustomerContent;
        // }
        // field(50109; "AT_Custom Invoice Date"; Date)
        // {
        //     Caption = 'Custom Invoice Date';
        //     DataClassification = CustomerContent;
        // }
        // field(50110; "AT_Custom Invoice No."; Code[50])
        // {
        //     Caption = 'Custom Invoice No.';
        //     DataClassification = CustomerContent;
        // }
        // field(50111; "AT_Remarks"; Text[1000])
        // {
        //     Caption = 'Remarks';
        //     DataClassification = CustomerContent;
        // }
        // field(50112; "AT_Other Comments"; Text[500])
        // {
        //     Caption = 'Other Comments';
        //     DataClassification = CustomerContent;
        // }
        // field(50113; "AT_Bank"; Code[20])
        // {
        //     Caption = 'Bank';
        //     TableRelation = "Bank Account"."No.";
        //     DataClassification = CustomerContent;
        // }
        // field(50114; "AT_Currency Exchange Rate"; Decimal)
        // {
        //     Caption = 'Currency Exchange';
        //     DecimalPlaces = 2 : 5;
        //     DataClassification = CustomerContent;
        // }
    }
}
