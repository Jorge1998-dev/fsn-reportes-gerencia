report 50212 "FSN Inventario"
{
    ApplicationArea = All;
    Caption = 'FSN Inventario';
    UsageCategory = ReportsAndAnalysis;
    dataset
    {
        dataitem(ValueEntry; "Value Entry")
        {
            RequestFilterFields = "Posting Date";
            DataItemTableView = SORTING("Posting Date", "Item No.") WHERE("Item Ledger Entry Type" = CONST(Sale));
            column(IdRestaurante; NumeroSucursal)
            {
            }
            column(Motivo; "Reason Code")
            {
            }
            column(Fecha; "Posting Date")
            {
            }
            // column(ItemLedgerEntryType; "Item Ledger Entry Type")
            // {
            // }
            // column(DocumentNo; "Document No.")
            // {
            // }
            column(CodArticulo; "Item No.")
            {
            }
            column(Articulo; Description)
            {
            }
            // column(ItemLedgerEntryNo; "Item Ledger Entry No.")
            // {
            // }
            dataitem(Item_Ledger_Entry; "Item Ledger Entry")
            {
                DataItemLink = "Entry No." = field("Item Ledger Entry No."), "Item No." = field("Item No.");
                column(UM; "Unit of Measure Code")
                {
                }
            }
            column(Total_producido; "Item Ledger Entry Quantity")
            {
            }

            column(CostAmount;CostAmount)
            {
                Caption = 'Costo Promedio';
                DecimalPlaces = 0 : 2;
            }

            column(User_ID; "User ID")
            {
            }

            trigger OnAfterGetRecord()
            begin
                ValueEntries.Reset();
                ValueEntries.SetRange("Item Ledger Entry Type", ValueEntries."Item Ledger Entry Type"::Sale);
                ValueEntries.SetRange("Posting Date", "Posting Date");
                ValueEntries.SetRange("Item No.", "Item No.");

                If ValueEntries.FindSet() then begin
                    ValueEntries.CalcSums("Item Ledger Entry Quantity", "Cost Posted to G/L");
                    if ValueEntries."Cost Posted to G/L" <> 0 then begin
                        CostAmount := ValueEntries."Cost Posted to G/L" / ValueEntries."Item Ledger Entry Quantity";
                    end else begin
                        CostAmount := 0;
                    end;
                end;


                if "Location Code" = 'BR1200' then
                    NumeroSucursal := 1
                else
                    if "Location Code" = 'BR1300' then
                        NumeroSucursal := 2
                    else
                        if "Location Code" = 'BR1400' then
                            NumeroSucursal := 3
                        else
                            if "Location Code" = 'BR1500' then
                                NumeroSucursal := 4
            end;



            // trigger OnAfterGetRecord()
            // begin

            // end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }

    var
        NumeroSucursal: Integer;
        ValueEntries: Record "Value Entry";
        CostAmount: Decimal;
}
