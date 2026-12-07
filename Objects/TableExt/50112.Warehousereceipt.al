pageextension 50112 MyExtension extends "Warehouse Receipt"
{


    actions
    {
        addafter("&Print")
        {
            action("DElete all")
            {
                ApplicationArea = all;
                trigger OnAction()
                var
                    Tracspec: Record "Tracking Specification";
                    recItemreser: Record "Reservation Entry";
                begin
                    if recItemreser.FindSet() then
                        recItemreser.DeleteAll();

                end;
            }
        }
    }

    var
        myInt: Integer;
}