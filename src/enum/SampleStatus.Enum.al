enum 50100 "Sample Status"
{
    Extensible = true;
    Caption = 'Sample Status';

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Open)
    {
        Caption = 'Open';
    }
    value(2; "In Progress")
    {
        Caption = 'In Progress';
    }
    value(3; Completed)
    {
        Caption = 'Completed';
    }
}
