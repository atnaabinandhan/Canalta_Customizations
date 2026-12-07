page 50140 "Sample Card"
{
    Caption = 'Sample Card';
    PageType = Card;
    SourceTable = "Sample Card";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Log No."; Rec."Log No.")
                {
                    ApplicationArea = All;
                }
                field("Log Date"; Rec."Log Date")
                {
                    ApplicationArea = All;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Product No."; Rec."Product No.")
                {
                    ApplicationArea = All;
                }
                field("Product Description"; Rec."Product Description")
                {
                    ApplicationArea = All;
                }
                field("Wo. Ref"; Rec."Wo. Ref")
                {
                    ApplicationArea = All;
                }
                field(Grade; Rec.Grade)
                {
                    ApplicationArea = All;
                }
                field(Qty; Rec.Qty)
                {
                    ApplicationArea = All;
                }
                field("Sample Qty. to Pour"; Rec."Sample Qty. to Pour")
                {
                    ApplicationArea = All;
                }
                field("Pattern Made By"; Rec."Pattern Made By")
                {
                    ApplicationArea = All;
                }
                field("NDT Condition"; Rec."NDT Condition")
                {
                    ApplicationArea = All;
                }
            }
            group(PatternShop)
            {
                Caption = 'Pattern Shop';

                field("Pattern Dim Insp Rep No."; Rec."Pattern Dim Insp Rep No.")
                {
                    ApplicationArea = All;
                }
                field("Pattern Shop Date"; Rec."Pattern Shop Date")
                {
                    ApplicationArea = All;
                }
                field("Method Card No."; Rec."Method Card No.")
                {
                    ApplicationArea = All;
                }
                field("Min Wall Thick As Per Drg"; Rec."Min Wall Thick As Per Drg")
                {
                    ApplicationArea = All;
                }
                field("Pattern Liquid Wt"; Rec."Pattern Liquid Wt")
                {
                    ApplicationArea = All;
                }
                field("Pattern Cast Wt"; Rec."Pattern Cast Wt")
                {
                    ApplicationArea = All;
                }
                field("Sample Or Resample"; Rec."Sample Or Resample")
                {
                    ApplicationArea = All;
                }
                field("Sample Resample Type"; Rec."Sample Resample Type")
                {
                    ApplicationArea = All;
                }
                field("Sample Resample Reasons"; Rec."Sample Resample Reasons")
                {
                    ApplicationArea = All;
                }
            }
            group(Moulding)
            {
                Caption = 'Moulding';

                field("Mould Core Made On"; Rec."Mould Core Made On")
                {
                    ApplicationArea = All;
                }
                field("Mould Core Process On"; Rec."Mould Core Process On")
                {
                    ApplicationArea = All;
                }
                field("Wall Thickness"; Rec."Wall Thickness")
                {
                    ApplicationArea = All;
                }
                field("Mould Hardness"; Rec."Mould Hardness")
                {
                    ApplicationArea = All;
                }
                field("Pour Date"; Rec."Pour Date")
                {
                    ApplicationArea = All;
                }
                field("Pour Temp"; Rec."Pour Temp")
                {
                    ApplicationArea = All;
                }
                field("Pouring Time"; Rec."Pouring Time")
                {
                    ApplicationArea = All;
                }
                field("M Cooling"; Rec."M Cooling")
                {
                    ApplicationArea = All;
                }
                field("Mould Sand Wt"; Rec."Mould Sand Wt")
                {
                    ApplicationArea = All;
                }
                field("Core Sand Wt"; Rec."Core Sand Wt")
                {
                    ApplicationArea = All;
                }
                field("Zircon Sand Wt"; Rec."Zircon Sand Wt")
                {
                    ApplicationArea = All;
                }
                field("CO2 Gas Wt"; Rec."CO2 Gas Wt")
                {
                    ApplicationArea = All;
                }
                field("Coating Wt"; Rec."Coating Wt")
                {
                    ApplicationArea = All;
                }
                field("Coating Make"; Rec."Coating Make")
                {
                    ApplicationArea = All;
                }
                field("Heat No."; Rec."Heat No.")
                {
                    ApplicationArea = All;
                }
                field("Sleeve Make"; Rec."Sleeve Make")
                {
                    ApplicationArea = All;
                }
                field("Moulding Remarks"; Rec."Moulding Remarks")
                {
                    ApplicationArea = All;
                }
            }
            group(Knockout)
            {
                Caption = 'Knockout';
                field("Receive Date"; Rec."Receive Date")
                {
                    ApplicationArea = all;
                }
                field("Knock Out Date"; Rec."Knock Out Date")
                {
                    ApplicationArea = All;
                }
                field("Gas Arc Cutting Date"; Rec."Gas Arc Cutting Date")
                {
                    ApplicationArea = All;
                }
                field("LPG Consumption"; Rec."LPG Consumption")
                {
                    ApplicationArea = All;
                }
                field("CO2 Gas Consumption"; Rec."CO2 Gas Consumption")
                {
                    ApplicationArea = All;
                }
                field("Arc Cutting Elect Consumption"; Rec."Arc Cutting Elect Consumption")
                {
                    ApplicationArea = All;
                }
                field("Knockout Liquid Wt"; Rec."Knockout Liquid Wt")
                {
                    ApplicationArea = All;
                }
                field("Rough Casting Wt"; Rec."Rough Casting Wt")
                {
                    ApplicationArea = All;
                }
                field("Return Wt"; Rec."Return Wt")
                {
                    ApplicationArea = All;
                }
            }
            group(HeatTreatment)
            {
                Caption = 'Heat Treatment';

                field("Heat Treatment Date"; Rec."Heat Treatment Date")
                {
                    ApplicationArea = All;
                }
                field("Heat Treatment Cycle No."; Rec."Heat Treatment Cycle No.")
                {
                    ApplicationArea = All;
                }
                field("Heat Treatment Cycle"; Rec."Heat Treatment Cycle")
                {
                    ApplicationArea = All;
                }
                field("Heat Treatment Temp"; Rec."Heat Treatment Temp")
                {
                    ApplicationArea = All;
                }
            }
            group(Fettling)
            {
                Caption = 'Fettling';

                field("Fettling Received On"; Rec."Fettling Received On")
                {
                    ApplicationArea = All;
                }
                field("Fettling Observation"; Rec."Fettling Observation")
                {
                    ApplicationArea = All;
                }
                field("Casting To Inspn On"; Rec."Casting To Inspn On")
                {
                    ApplicationArea = All;
                }
                field("Fettling Completed On"; Rec."Fettling Completed On")
                {
                    ApplicationArea = All;
                }
                field("Fettling Liquid Wt"; Rec."Fettling Liquid Wt")
                {
                    ApplicationArea = All;
                }
                field("Fettling Casting Wt"; Rec."Fettling Casting Wt")
                {
                    ApplicationArea = All;
                }
            }
            group(Inspection)
            {
                Caption = 'Inspection';

                field("Casting Received On"; Rec."Casting Received On")
                {
                    ApplicationArea = All;
                }
                field("Cast Marked On"; Rec."Cast Marked On")
                {
                    ApplicationArea = All;
                }
                field("Dim Report No."; Rec."Dim Report No.")
                {
                    ApplicationArea = All;
                }
                field("Dim Report Date"; Rec."Dim Report Date")
                {
                    ApplicationArea = All;
                }
                field("Finished Casting Wt"; Rec."Finished Casting Wt")
                {
                    ApplicationArea = All;
                }
                field("Inspection Status"; Rec."Inspection Status")
                {
                    ApplicationArea = All;
                }
            }
            group(NDT)
            {
                Caption = 'NDT';

                field("NDT Casting Received On"; Rec."NDT Casting Received On")
                {
                    ApplicationArea = All;
                }
                field("NDT No."; Rec."NDT No.")
                {
                    ApplicationArea = All;
                }
                field("RT No."; Rec."RT No.")
                {
                    ApplicationArea = All;
                }
                field("RT Date"; Rec."RT Date")
                {
                    ApplicationArea = All;
                }
                field("UT No."; Rec."UT No.")
                {
                    ApplicationArea = All;
                }
                field("UT Date"; Rec."UT Date")
                {
                    ApplicationArea = All;
                }
                field("DP No."; Rec."DP No.")
                {
                    ApplicationArea = All;
                }
                field("DP Date"; Rec."DP Date")
                {
                    ApplicationArea = All;
                }
                field("MPI No."; Rec."MPI No.")
                {
                    ApplicationArea = All;
                }
                field("MPI Date"; Rec."MPI Date")
                {
                    ApplicationArea = All;
                }

                field("NDT Result"; Rec."NDT Result")
                {
                    ApplicationArea = All;
                }
                // field("NDT Report No."; Rec."NDT Report No.")
                // {
                //     ApplicationArea = All;
                // }
                // field("NDT Report Date"; Rec."NDT Report Date")
                // {
                //     ApplicationArea = All;
                // }
                field("NDT Coverage"; Rec."NDT Coverage")
                {
                    ApplicationArea = all;
                }
            }
            group(Machining)
            {
                Caption = 'Machining';

                field("Scope Of Machining"; Rec."Scope Of Machining")
                {
                    ApplicationArea = All;
                }
                field("Machining Observation"; Rec."Machining Observation")
                {
                    ApplicationArea = All;
                }
                field("Machining Status"; Rec."Machining Status")
                {
                    ApplicationArea = All;
                }
            }
            group(QA)
            {
                Caption = 'QA';

                field("QA Decision"; Rec."QA Decision")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}