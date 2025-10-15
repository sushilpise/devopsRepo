trigger AccountTrigger on Account (before insert, before update) {

    // Before insert: Create a follow-up task for new accounts
    if (Trigger.isBefore && Trigger.isInsert) {
        for (Account acc : Trigger.new) {
            if (acc.Name != null) {
                // Logic to create a follow-up task can go here
                System.debug('New account created: ' + acc.Name);
            }
        }
    }

    // Before update: Log changes to specific fields
    if (Trigger.isBefore && Trigger.isUpdate) {
        for (Account acc : Trigger.new) {
            // Use Trigger.oldMap to get the previous version of the record
            Account oldAccount = Trigger.oldMap.get(acc.Id);

            // Check if the Name field was changed
            if (acc.Name != oldAccount.Name) {
                System.debug('Account name changed from ' + oldAccount.Name + ' to ' + acc.Name);
            }
        }
    }
}