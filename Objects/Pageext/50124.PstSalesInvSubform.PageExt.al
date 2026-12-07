
pageextension 50124 "Posted Sales Inv Sub Ext" extends "Posted Sales Invoice Subform"
{
    actions
    {
        addafter(ItemTrackingEntries)
        {
            action("MTC Invoice")
            {
                Caption = 'MTC Invoice';
                ApplicationArea = All;
                Image = Invoice;

                trigger OnAction()
                var
                    MTCHdr: Record "Pst MTC Invoice Header";
                begin
                    if Rec.Type <> Rec.Type::Item then
                        exit;

                    if not MTCHdr.Get(Rec."Document No.", Rec."Line No.") then begin
                        MTCHdr.Init();
                        MTCHdr."Invoice No" := Rec."Document No.";
                        MTCHdr."Invoice Line No." := Rec."Line No.";
                        MTCHdr.Product := Rec."No.";

                        MTCHdr.UpdateTCGradeStandard();
                        MTCHdr.Insert(true);
                    end;
                    Commit();

                    MTCHdr.Reset();
                    MTCHdr.SetRange("Invoice No", Rec."Document No.");
                    MTCHdr.SetRange("Invoice Line No.", Rec."Line No.");

                    Page.RunModal(Page::"Pst MTC Card", MTCHdr);
                end;
            }
        }
    }
}
