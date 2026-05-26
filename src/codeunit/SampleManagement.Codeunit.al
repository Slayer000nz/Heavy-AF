codeunit 50100 "Sample Management"
{
    Description = 'Provides management functions for Sample Table records.';

    procedure CreateSampleRecord(RecordNo: Code[20]; Description: Text[100]; Amount: Decimal): Boolean
    var
        SampleTable: Record "Sample Table";
    begin
        if SampleTable.Get(RecordNo) then
            exit(false);

        SampleTable.Init();
        SampleTable."No." := RecordNo;
        SampleTable.Description := Description;
        SampleTable.Amount := Amount;
        SampleTable.Status := SampleTable.Status::Open;
        SampleTable.Insert(true);
        exit(true);
    end;

    procedure UpdateStatus(RecordNo: Code[20]; NewStatus: Enum "Sample Status"): Boolean
    var
        SampleTable: Record "Sample Table";
    begin
        if not SampleTable.Get(RecordNo) then
            exit(false);

        SampleTable.Status := NewStatus;
        SampleTable.Modify(true);
        exit(true);
    end;
}
