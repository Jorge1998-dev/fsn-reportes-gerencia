report 70201 "FSN Ventas vs Costos"
{
    ApplicationArea = All;
    Caption = 'FSN Ventas vs Costos';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './src/rdlc/FSNVentasCostos.rdlc';
    AdditionalSearchTerms = 'ventas,costos,FSN';

    dataset
    {


        dataitem("FNS Trans Header"; "FNS Trans Header")
        {
            DataItemTableView = SORTING("Folder Date", "Counter Full") where("Folder Date" = filter(<> ''));
            RequestFilterFields = "Date";

            dataitem("FNS Trans Line"; "FNS Trans Line")
            {
                PrintOnlyIfDetail = true;
                DataItemLink = "Counter Full" = field("Counter Full"), "Receipt No." = field("Receipt No.");
                DataItemTableView = sorting("Line No.");

                column(Promo_Id; "Promo Id")
                {
                }
                column(Promo_Name; "Promo Name")
                {
                }
                column(ArticuloID; "Item ID")
                {
                }
                column(Item_Name; "Item Name")
                {
                }

                dataitem(Item; Item)
                {
                    DataItemLink = "Integration ID FNS" = field("Item ID");
                    column(No_; "No.")
                    {
                    }
                    column(Description; Description)
                    {
                    }
                    column(Unit_Cost; "Unit Cost")
                    {
                    }

                    dataitem("LSC Transaction Header"; "LSC Transaction Header")
                    {
                        DataItemLinkReference = "FNS Trans Header";
                        DataItemLink = "NCF OPT" = field("Counter Full"), "Receipt No." = field("Receipt No.");
                        // RequestFilterFields = "Store No.", Date;

                        dataitem("LSC Store"; "LSC Store")
                        {
                            DataItemLink = "No." = field("Store No.");
                            column(StoreName; Name)
                            {
                            }
                        }
                        column(Date; Date)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            ValueEntries.Reset();
                            ValueEntries.SetRange("Item Ledger Entry Type", ValueEntries."Item Ledger Entry Type"::Sale);
                            ValueEntries.SetRange("Posting Date", "LSC Transaction Header".Date);
                            ValueEntries.SetRange("Item No.", Item."No.");

                            If ValueEntries.FindSet() then begin
                                ValueEntries.CalcSums("Invoiced Quantity", "Cost Posted to G/L");
                                if ValueEntries."Cost Posted to G/L" <> 0 then begin
                                    CostAmount :=  ValueEntries."Cost Posted to G/L"/ ValueEntries."Invoiced Quantity";
                                end else begin
                                    CostAmount := 0;
                                end;
                            end;
                        end;
                    }
                    trigger OnPreDataItem()
                    begin
                        // Clear(CostAmount);
                        SetFilter("No.", '<>%1', '');
                    end;
                }

                column(Qty;"Qty")
                {
                }

                column(Price;"Net Total"/Qty)
                {
                }

                column(Net_Total;"Net Total")
                {
                }

                column(Costo_Unitario; CostAmount)
                {
                }

                column(Costo_Total; CostAmount * Qty)
                {
                }



                trigger OnPreDataItem()
                begin
                    SetFilter("Type", '%1|%2|%3|%4', "Type"::Item, "Type"::Promo, "Type"::PromoItem, "Type"::ChildItem);
                    SetFilter("Item ID", '<>%1&<>%2', '120', '');
                end;


            }
            trigger OnPreDataItem()
            begin
                SetFilter("Counter Full", '<>%1', '');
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
    ValueEntries: Record "Value Entry";
    CostAmount: Decimal;
}