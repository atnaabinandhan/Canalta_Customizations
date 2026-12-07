page 50106 "AT Melting parameters"
{
    PageType = Document;
    //ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "AT Melting Parameters";
    Caption = 'Melting Parameters';
    InsertAllowed = false;
    DeleteAllowed = false;
    Editable = true;
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Parameters';
                group("Furnace 'ON' Time & Tapping Time")
                {
                    field("Initial Time"; Rec."Initial Time")
                    {
                        ApplicationArea = All;
                        Caption = 'Initial';
                    }
                    field("Final Time"; Rec."Final Time")
                    {
                        ApplicationArea = All;
                        Caption = 'Final';
                    }
                }

                field("Total Melting Time"; Rec."Total Melting Time")
                {
                    ApplicationArea = All;
                    Caption = 'Total Time (hrs,Min)';
                }

                field("Tapping Temperature"; Rec."Tapping Temperature")
                {
                    ApplicationArea = All;
                    Caption = 'Tapping Temp(°C)';
                }
                field("Pouring Temp Initial"; Rec."Pouring Temp Initial")
                {
                    ApplicationArea = All;
                    Caption = 'Pouring Temp (Initial pouring reading)°C';
                }
                field("Pouring Temp Middle"; Rec."Pouring Temp Middle")
                {
                    ApplicationArea = All;
                    Caption = 'Pouring Temp (Middle pouring reading)°C';
                }
                field("Pouring Temp Final"; Rec."Pouring Temp Final")
                {
                    ApplicationArea = All;
                    Caption = 'Pouring Temp (Final pouring reading)°C';
                }
                group("Energy Meter Reading")
                {
                    field("EM Initial Reading"; Rec."EM Initial Reading")
                    {
                        ApplicationArea = All;
                        Caption = 'Initial Reading';
                    }
                    field("EM Final Reading"; Rec."EM Final Reading")
                    {
                        ApplicationArea = All;
                        Caption = 'Final Reading';
                    }
                }
                field("EM Total Units"; Rec."EM Total Units")
                {
                    ApplicationArea = All;
                    Caption = 'Total Units';
                }
                field("Unit of MT"; Rec."Unit of MT")
                {
                    ApplicationArea = All;
                    Caption = 'Unit / MT';
                }
                field("Line Current"; Rec."Line Current")
                {
                    ApplicationArea = All;
                    Caption = 'Line Current (Amps)';
                }
                field("Line Voltage"; Rec."Line Voltage")
                {
                    ApplicationArea = All;
                    Caption = 'Line Voltage';
                }
                field(Frequency; Rec.Frequency)
                {
                    ApplicationArea = All;
                    Caption = 'Frequency';
                }
                field("Kilo Watts"; Rec."Kilo Watts")
                {
                    ApplicationArea = All;
                    Caption = 'Kilo Watt';
                }
                field("Coil Voltage"; Rec."Coil Voltage")
                {
                    ApplicationArea = All;
                    Caption = 'Coil Voltage';
                }
                field(GLD; Rec.GLD)
                {
                    ApplicationArea = All;
                    Caption = 'GLD';
                }
                group("Water Temp (°C)")
                {
                    field("Water Initial Reading"; Rec."Water Initial Reading")
                    {
                        ApplicationArea = All;
                        Caption = 'Initial Reading';
                    }
                    field("Water Final Reading"; Rec."Water Final Reading")
                    {
                        ApplicationArea = All;
                        Caption = 'Final Reading';
                    }
                }

                field("Laddle Reference"; Rec."Laddle Reference")
                {
                    ApplicationArea = All;
                    Caption = 'Laddle Ref.';
                }
                field("Pouring Type"; Rec."Pouring Type")
                {
                    ApplicationArea = All;
                    Caption = 'Pouring';
                    OptionCaption = ' ,Hand Shank,Lip Pouring,Bot Pouring';
                }
                field("Laddle Condition"; Rec."Laddle Condition")
                {
                    ApplicationArea = All;
                    Caption = 'Laddle Condition';
                }
                field("2.5 Ton Laddle"; Rec."2.5 Ton Laddle")
                {
                    ApplicationArea = All;
                    Caption = '2.5 Ton Laddle';
                }
                field("1 Ton Laddle"; Rec."1 Ton Laddle")
                {
                    ApplicationArea = All;
                    Caption = '1 Ton Laddle';
                }
                group("LPG Consumptions")
                {
                    field("LPG Initial Reading"; Rec."LPG Initial Reading")
                    {
                        ApplicationArea = All;
                        Caption = 'Initial Reading';
                    }
                    field("LPG Final Reading"; Rec."LPG Final Reading")
                    {
                        ApplicationArea = All;
                        Caption = 'Final Reading';
                    }
                }

                field("Total Consumption"; Rec."Total Consumption")
                {
                    ApplicationArea = All;
                    Caption = 'Total Consumption (kgs) x 2.2';
                }
            }
        }
    }

    // actions
    // {
    //     area(Processing)
    //     {
    //         action(ActionName)
    //         {

    //             trigger OnAction()
    //             begin

    //             end;
    //         }
    //     }
    // }

    var
    // Initial: Time;
    // Final: Time;
    // TotalTime: Time;
    // TappingTemp: Decimal;
    // PouringTempInit: Decimal;
    // PouringTempFinal: Decimal;
    // PouringTempMiddle: Decimal;
    // Initialreading: Decimal;
    // finalreading: Decimal;
    // Totalunits: Decimal;
    // UnitMT: Code[10];
    // LineCurrent: Integer;
    // LineVoltage: Integer;
    // Frequency: Integer;
    // KiloWatts: Decimal;
    // CoilVoltage: Decimal;
    // GLD: Decimal;
    // WaterINitRead: Decimal;
    // WaterFinalRead: Decimal;
    // Laddleref: Text[250];
    // Pouring: Option;
    // LaddleCondition: Text[250];
    // Laddle1: Text[250];
    // Laddle2: Text[250];
    // LPGInitReading: Decimal;
    // LPGFinalReading: Decimal;
    // TotalConsump: Decimal;





}