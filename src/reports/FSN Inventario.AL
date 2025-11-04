report 70200 "FSN Waste"
{
    ApplicationArea = All;
    Caption = 'FSN Waste';
    UsageCategory = ReportsAndAnalysis;
    AdditionalSearchTerms = 'FSN, waste, FSN waste';
    dataset
    {
        dataitem(ValueEntry; "Value Entry")
        {
            RequestFilterFields = "Posting Date";
            DataItemTableView = SORTING("Posting Date", "Item No.") WHERE("Document No." = filter('<> VTA*'));
            column(IdRestaurante; NumeroSucursal)
            {
            }
            column(Motivo; "Reason Code")
            {
            }
            column(Fecha; "Posting Date")
            {
            }
            column(CodArticulo; "Item No.")
            {
            }
            column(Articulo; Description)
            {
            }
            dataitem(Item_Ledger_Entry; "Item Ledger Entry")
            {
                DataItemLink = "Entry No." = field("Item Ledger Entry No."), "Item No." = field("Item No.");
                column(UM; "Unit of Measure Code")
                {
                }
            }
            column(Cantidad; "Item Ledger Entry Quantity")
            {
            }
            column(CostoTotal; "cost Amount (Actual)")
            {
            }

            column(User_ID; "User ID")
            {
            }

            trigger OnPreDataItem()
            begin
                ValueEntries.SetFilter("Item Ledger Entry Type", '<>%1', ValueEntries."Item Ledger Entry Type"::Sale);
            end;

            trigger OnAfterGetRecord()
            begin
                // ValueEntries.Reset();
                // ValueEntries.SetRange("Item Ledger Entry Type", ValueEntries."Item Ledger Entry Type"::Sale);
                // ValueEntries.SetRange("Posting Date", "Posting Date");
                // ValueEntries.SetRange("Item No.", "Item No.");

                // If ValueEntries.FindSet() then begin
                //     ValueEntries.CalcSums("Item Ledger Entry Quantity", "Cost Posted to G/L");
                //     if ValueEntries."Cost Posted to G/L" <> 0 then begin
                //         CostAmount := ValueEntries."Cost Posted to G/L" / ValueEntries."Item Ledger Entry Quantity";
                //     end else begin
                //         CostAmount := 0;
                //     end;
                // end;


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
    // CostAmount: Decimal;
}
