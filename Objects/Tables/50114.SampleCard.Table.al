table 50114 "Sample Card"
{
    Caption = 'Sample Card';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Log No."; Code[20])
        {
            Caption = 'Log No.';
        }
        field(2; "Log Date"; Date)
        {
            Caption = 'Date';
        }
        field(3; "Customer No."; Code[20])
        {
            Caption = 'Customer';
            TableRelation = Customer;

            trigger OnValidate()
            begin
                if "Customer No." <> xRec."Customer No." then
                    Validate("Product No.", '');
            end;
        }
        field(4; "Product No."; Code[20])
        {
            Caption = 'Product';
            TableRelation = "Item Customer Mapping"."Item No." where("Customer No." = field("Customer No."));
        }
        field(5; "Product Description"; Text[100])
        {
            Caption = 'Product Description';
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field("Product No.")));
            Editable = false;
        }
        field(6; "Wo. Ref"; Code[20])
        {
            Caption = 'Wo. Ref';
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order), "Sell-to Customer No." = field("Customer No."));

            trigger OnValidate()
            var
                SalesLine: Record "Sales Line";
            begin
                "Scope Of Machining" := '';
                if "Wo. Ref" = '' then
                    exit;
                SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
                SalesLine.SetRange("Document No.", "Wo. Ref");
                SalesLine.SetRange(Type, SalesLine.Type::Item);
                SalesLine.SetRange("No.", "Product No.");
                if SalesLine.FindFirst() then
                    "Scope Of Machining" := Format(SalesLine."Supply Condition");
            end;
        }

        field(7; Grade; Text[50])
        {
            Caption = 'Grade';
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Grade where("No." = field("Product No.")));
            Editable = false;
        }
        field(8; Qty; Decimal)
        {
            Caption = 'Qty';
            DecimalPlaces = 0 : 5;
        }
        field(9; "Sample Qty. to Pour"; Decimal)
        {
            Caption = 'Sample Qty. to Pour';
            DecimalPlaces = 0 : 5;
        }
        field(10; "Pattern Made By"; Option)
        {
            Caption = 'Pattern Made By';
            OptionMembers = " ",Customer;
        }
        field(11; "NDT Condition"; Text[100])
        {
            Caption = 'NDT Condition';
        }

        field(20; "Pattern Dim Insp Rep No."; Code[20])
        {
            Caption = 'Pattern Dim. Insp. Rep. No.';
        }
        field(21; "Pattern Shop Date"; Date)
        {
            Caption = 'Pattern Shop Date';
        }
        field(22; "Method Card No."; Code[20])
        {
            Caption = 'Method Card No.';
        }
        field(23; "Min Wall Thick As Per Drg"; Decimal)
        {
            Caption = 'Min. Wall Thick as per Drg.';
            DecimalPlaces = 0 : 5;
        }
        field(24; "Pattern Liquid Wt"; Decimal)
        {
            Caption = 'Liquid Wt';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = lookup("Item Drawing"."Liquid Weight (KG)" where("Item No." = field("Product No.")));
            Editable = false;
        }
        field(25; "Pattern Cast Wt"; Decimal)
        {
            Caption = 'Cast Wt';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            CalcFormula = lookup("Item Drawing"."Cast Weight (KG)" where("Item No." = field("Product No.")));
            Editable = false;
        }
        field(26; "Sample Or Resample"; Option)
        {
            Caption = 'Sample/Resample';
            OptionMembers = Sample,Resample;
        }
        field(27; "Sample Resample Type"; Option)
        {
            Caption = 'Sample/Resample Type';
            OptionMembers = "New Item","Old Item";
        }
        field(28; "Sample Resample Reasons"; Text[250])
        {
            Caption = 'Sample/Resample Reasons';
        }
        field(30; "Mould Core Made On"; Date)
        {
            Caption = 'Mould/Core Made on';
        }
        field(31; "Mould Core Process On"; Date)
        {
            Caption = 'Mould/Core Process on';
        }
        field(32; "Wall Thickness"; Decimal)
        {
            Caption = 'Wall Thickness';
            DecimalPlaces = 0 : 5;
        }
        field(33; "Mould Hardness"; Decimal)
        {
            Caption = 'Mould Hardness';
            DecimalPlaces = 0 : 5;
        }
        field(34; "Pour Date"; Date)
        {
            Caption = 'Pour Date';
        }
        field(35; "Pour Temp"; Decimal)
        {
            Caption = 'Temp';
            DecimalPlaces = 0 : 5;
        }
        field(36; "Pouring Time"; Time)
        {
            Caption = 'Pouring Time';
        }
        field(37; "M Cooling"; Decimal)
        {
            Caption = 'Cooling';
            DecimalPlaces = 0 : 5;
        }
        field(38; "Mould Sand Wt"; Decimal)
        {
            Caption = 'Mould Sand wt';
            DecimalPlaces = 0 : 5;
        }
        field(39; "Core Sand Wt"; Decimal)
        {
            Caption = 'Core Sand';
            DecimalPlaces = 0 : 5;
        }
        field(40; "Zircon Sand Wt"; Decimal)
        {
            Caption = 'Zircon Sand wt';
            DecimalPlaces = 0 : 5;
        }
        field(41; "CO2 Gas Wt"; Decimal)
        {
            Caption = 'CO2 Gas wt';
            DecimalPlaces = 0 : 5;
        }
        field(42; "Coating Wt"; Decimal)
        {
            Caption = 'Coating wt';
            DecimalPlaces = 0 : 5;
        }
        field(43; "Coating Make"; Text[100])
        {
            Caption = 'Coating Make';
        }
        field(44; "Heat No."; Code[20])
        {
            Caption = 'Heat No.';
        }
        field(45; "Sleeve Make"; Text[100])
        {
            Caption = 'Sleeve Make';
        }
        field(46; "Moulding Remarks"; Text[250])
        {
            Caption = 'Remarks';
        }

        field(50; "Knock Out Date"; Date)
        {
            Caption = 'Knock Out Date';
        }
        field(51; "Gas Arc Cutting Date"; Date)
        {
            Caption = 'Gas/Arc Cutting Date';
        }
        field(52; "LPG Consumption"; Decimal)
        {
            Caption = 'LPG Consumption';
            DecimalPlaces = 0 : 5;
        }
        field(53; "CO2 Gas Consumption"; Decimal)
        {
            Caption = 'CO2 Gas Consumption';
            DecimalPlaces = 0 : 5;
        }
        field(54; "Arc Cutting Elect Consumption"; Decimal)
        {
            Caption = 'Arc Cutting Elect. Consumption';
            DecimalPlaces = 0 : 5;
        }
        field(55; "Knockout Liquid Wt"; Decimal)
        {
            Caption = 'Liquid wt';
            DecimalPlaces = 0 : 5;
        }
        field(56; "Rough Casting Wt"; Decimal)
        {
            Caption = 'Rough Casting Wt.';
            DecimalPlaces = 0 : 5;
        }
        field(57; "Return Wt"; Decimal)
        {
            Caption = 'Return wt';
            DecimalPlaces = 0 : 5;
        }
        field(60; "Heat Treatment Date"; Date)
        {
            Caption = 'Heat Treatment Date';
        }
        field(61; "Heat Treatment Cycle No."; Code[20])
        {
            Caption = 'Cycle No.';
        }
        field(62; "Heat Treatment Cycle"; Text[100])
        {
            Caption = 'Heat Treatment Cycle';
        }
        field(63; "Heat Treatment Temp"; Text[50])
        {
            Caption = 'Heat Treatment Temp';
        }
        field(70; "Fettling Received On"; Date)
        {
            Caption = 'Fettling Received on';
        }
        field(71; "Fettling Observation"; Text[250])
        {
            Caption = 'Fettling Observation';
        }
        field(72; "Casting To Inspn On"; Date)
        {
            Caption = 'Casting to Inspn. on';
        }
        field(73; "Fettling Completed On"; Date)
        {
            Caption = 'Fettling Comp. on';
        }
        field(74; "Fettling Liquid Wt"; Decimal)
        {
            Caption = 'Fettling Liquid wt';
            DecimalPlaces = 0 : 5;
        }
        field(75; "Fettling Casting Wt"; Decimal)
        {
            Caption = 'Fettling Casting wt';
            DecimalPlaces = 0 : 5;
        }
        field(80; "Casting Received On"; Date)
        {
            Caption = 'Casting Received on';
        }
        field(81; "Cast Marked On"; Date)
        {
            Caption = 'Cast Marked on';
        }
        field(82; "Dim Report No."; Code[20])
        {
            Caption = 'Dim. Report No.';
        }
        field(83; "Dim Report Date"; Date)
        {
            Caption = 'Dim. Report Date';
        }
        field(84; "Finished Casting Wt"; Decimal)
        {
            Caption = 'Finished Casting wt';
            DecimalPlaces = 0 : 5;
        }
        field(85; "Inspection Status"; Option)
        {
            Caption = 'Insp Status';
            OptionMembers = Yes,No;
        }
        field(90; "NDT Casting Received On"; Date)
        {
            Caption = 'Cast. Rec. on';
        }
        // field(91; "NDT Process"; Option)
        // {
        //     Caption = 'Process';
        //     OptionMembers = RT,UT,DP,MPI;
        // }
        field(92; "NDT No."; Code[20])
        {
            Caption = 'NDT No.';
        }
        field(93; "NDT Result"; Text[100])
        {
            Caption = 'NDT Result';
        }
        // field(94; "NDT Report No."; Code[20])
        // {
        //     Caption = 'NDT Report No.';
        // }
        // field(95; "NDT Report Date"; Date)
        // {
        //     Caption = 'NDT Report Date';
        // }
        field(96; "NDT Coverage"; Text[50])
        {
            Caption = 'NDT Coverage';
        }
        field(100; "Scope Of Machining"; Text[250])
        {
            Caption = 'Scope of Machining';
            Editable = false;
        }
        field(101; "Machining Observation"; Text[250])
        {
            Caption = 'Machining Observation';
        }
        field(102; "Machining Status"; Text[50])
        {
            Caption = 'Machining Status';
        }
        field(110; "QA Decision"; Option)
        {
            Caption = 'QA Decision';
            OptionMembers = " ","Cleared for Bulk Pour","Resample Required";
        }
        field(111; "RT No."; Code[20])
        {
            Caption = 'RT No.';
        }
        field(112; "RT Date"; Date)
        {
            Caption = 'RT Date';
        }
        field(113; "UT No."; Code[20])
        {
            Caption = 'UT No.';
        }
        field(114; "UT Date"; Date)
        {
            Caption = 'UT Date';
        }
        field(115; "DP No."; Code[20])
        {
            Caption = 'DP No.';
        }
        field(116; "DP Date"; Date)
        {
            Caption = 'DP Date';
        }
        field(117; "MPI No."; Code[20])
        {
            Caption = 'MPI No.';
        }
        field(118; "MPI Date"; Date)
        {
            Caption = 'MPI Date';
        }
        field(119; "Receive Date"; Date)
        {
            Caption = 'Knockout Receive Date';
        }
    }
    keys
    {
        key(PK; "Log No.")
        {
            Clustered = true;
        }
    }
}