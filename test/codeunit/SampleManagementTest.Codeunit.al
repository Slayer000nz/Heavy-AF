codeunit 50150 "Sample Management Test"
{
    Subtype = Test;
    TestPermissions = Disabled;

    var
        Assert: Codeunit Assert;
        LibraryRandom: Codeunit "Library - Random";
        IsInitialized: Boolean;

    local procedure Initialize()
    begin
        if IsInitialized then
            exit;

        IsInitialized := true;
        Commit();
    end;

    [Test]
    procedure TestCreateSampleRecord()
    var
        SampleTable: Record "Sample Table";
        SampleMgt: Codeunit "Sample Management";
        RecordNo: Code[20];
    begin
        // [SCENARIO] Creating a new sample record populates fields correctly
        Initialize();

        // [GIVEN] A record number that does not exist
        RecordNo := CopyStr(Format(LibraryRandom.RandInt(99999)), 1, 20);

        // [WHEN] A new sample record is created
        SampleMgt.CreateSampleRecord(RecordNo, 'Test Description', 100.00);

        // [THEN] The record exists with the expected values
        Assert.IsTrue(SampleTable.Get(RecordNo), 'Record should exist after creation.');
        Assert.AreEqual('Test Description', SampleTable.Description, 'Description should match.');
        Assert.AreEqual(100.00, SampleTable.Amount, 'Amount should match.');
        Assert.AreEqual(SampleTable.Status::Open, SampleTable.Status, 'Status should be Open.');
    end;

    [Test]
    procedure TestUpdateStatus()
    var
        SampleTable: Record "Sample Table";
        SampleMgt: Codeunit "Sample Management";
        RecordNo: Code[20];
    begin
        // [SCENARIO] Updating a record's status changes it correctly
        Initialize();

        // [GIVEN] An existing sample record
        RecordNo := CopyStr(Format(LibraryRandom.RandInt(99999)), 1, 20);
        SampleMgt.CreateSampleRecord(RecordNo, 'Status Test', 50.00);

        // [WHEN] The status is updated to Completed
        SampleMgt.UpdateStatus(RecordNo, SampleTable.Status::Completed);

        // [THEN] The record has the new status
        SampleTable.Get(RecordNo);
        Assert.AreEqual(SampleTable.Status::Completed, SampleTable.Status, 'Status should be Completed.');
    end;

    [Test]
    procedure TestCreateDuplicateRecordFails()
    var
        SampleMgt: Codeunit "Sample Management";
        RecordNo: Code[20];
        Result: Boolean;
    begin
        // [SCENARIO] Creating a duplicate record returns false
        Initialize();

        // [GIVEN] An existing sample record
        RecordNo := CopyStr(Format(LibraryRandom.RandInt(99999)), 1, 20);
        SampleMgt.CreateSampleRecord(RecordNo, 'Duplicate Test', 25.00);

        // [WHEN] Attempting to create a record with the same number
        Result := SampleMgt.CreateSampleRecord(RecordNo, 'Duplicate Test 2', 50.00);

        // [THEN] The creation returns false
        Assert.IsFalse(Result, 'Creating a duplicate record should return false.');
    end;
}
