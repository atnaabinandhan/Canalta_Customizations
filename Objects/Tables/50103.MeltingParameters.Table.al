table 50103 "AT Melting Parameters"
{
    DataClassification = CustomerContent;
    Caption = 'Melting Parameters';

    fields
    {
        field(1; "Line No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Line No.';
        }
        field(2; "Journal Batch Name"; Code[20])
        {
            Caption = 'Journal Batch Name';
        }
        field(3; "Journal Template Name"; Code[20])
        {
            Caption = 'Journal Template Name';
        }
        field(4; "Source No"; Code[20])
        {
            Caption = 'Source No';
        }
        field(5; "Document No"; Code[20])
        {
            Caption = 'Document No';
        }


        field(10; "Initial Time"; Time)
        {
            Caption = 'Initial Time';
        }
        field(11; "Final Time"; Time)
        {
            Caption = 'Final Time';
        }
        field(12; "Total Melting Time"; Duration)
        {
            Caption = 'Total Time';
        }
        field(20; "Tapping Temperature"; Decimal)
        {
            Caption = 'Tapping Temp(°C)';
        }
        field(21; "Pouring Temp Initial"; Decimal)
        {
            Caption = 'Pouring Temp (Initial)°C';
        }
        field(22; "Pouring Temp Middle"; Decimal)
        {
            Caption = 'Pouring Temp (Middle)°C';
        }
        field(23; "Pouring Temp Final"; Decimal)
        {
            Caption = 'Pouring Temp (Final)°C';
        }
        field(30; "EM Initial Reading"; Decimal)
        {
            Caption = 'Initial Reading';
        }
        field(31; "EM Final Reading"; Decimal)
        {
            Caption = 'Final Reading';
        }
        field(32; "EM Total Units"; Decimal)
        {
            Caption = 'Total Units';
        }
        field(33; "Unit of MT"; Code[10])
        {
            Caption = 'Unit / MT';
        }
        field(40; "Line Current"; Integer)
        {
            Caption = 'Line Current (Amps)';
        }
        field(41; "Line Voltage"; Integer)
        {
            Caption = 'Line Voltage';
        }
        field(42; Frequency; Integer)
        {
            Caption = 'Frequency';
        }
        field(43; "Kilo Watts"; Decimal)
        {
            Caption = 'Kilo Watt';
        }
        field(44; "Coil Voltage"; Decimal)
        {
            Caption = 'Coil Voltage';
        }
        field(45; GLD; Decimal)
        {
            Caption = 'GLD';
        }
        field(50; "Water Initial Reading"; Decimal)
        {
            Caption = 'Water Initial Reading';
        }
        field(51; "Water Final Reading"; Decimal)
        {
            Caption = 'Water Final Reading';
        }
        field(60; "Laddle Reference"; Text[250])
        {
            Caption = 'Laddle Ref.';
        }
        field(61; "Pouring Type"; Option)
        {
            Caption = 'Pouring';
            OptionMembers = " ","Hand Shank","Lip Pouring","Bot Pouring";
            OptionCaption = ' ,Hand Shank,Lip Pouring,Bot Pouring';
        }
        field(62; "Laddle Condition"; Text[250])
        {
            Caption = 'Laddle Condition';
        }
        field(63; "2.5 Ton Laddle"; Text[250])
        {
            Caption = '2.5 Ton Laddle';
        }
        field(64; "1 Ton Laddle"; Text[250])
        {
            Caption = '1 Ton Laddle';
        }
        field(70; "LPG Initial Reading"; Decimal)
        {
            Caption = 'LPG Initial Reading';
        }
        field(71; "LPG Final Reading"; Decimal)
        {
            Caption = 'LPG Final Reading';
        }
        field(72; "Total Consumption"; Decimal)
        {
            Caption = 'Total Consumption (kgs) x 2.2';
        }
        field(73; "Document Line No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {

        key(PK; "Document No", "Document Line No.")
        {
            Clustered = true;
        }

    }
}