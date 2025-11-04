table 70201 "FNS Detalle Ventas"
{
    Caption = 'FNS Detalle Ventas';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(2; "Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Store No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Receipt No."; Code[20])
        {
            Caption = 'Receipt No.';
            DataClassification = ToBeClassified;
        }
        field(5; "Counter Full"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Unit Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Promo Id"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Promo Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }
        field(10; "Item Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Qty"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Net Total"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Unit Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Cost"; Decimal)
        {
            Caption = 'Cost (calc)';
            DataClassification = ToBeClassified;
        }
        field(15; "Folder Date"; Code[8])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "File Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(K1; "Date", "Store No.", "Receipt No.", "Counter Full") { }
        key(K2; "Counter Full") { }
        key(K3; "Item No.", "Date") { }
    }
}