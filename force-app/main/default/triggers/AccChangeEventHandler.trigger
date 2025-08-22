/**********************************
 * Author: Sury Ram
 * Trigger for Account Change Event
 * 
 * *********************************/
trigger AccChangeEventHandler on AccountChangeEvent (after insert) {

    List<AccountChangeEvent> changes = Trigger.new;
    
    Set<String> accIds = new Set<String>();
    
    for (AccountChangeEvent change : changes) {
        List<String> recordIds = change.ChangeEventHeader.getRecordIds();
        accIds.addAll(recordIds);
    }
    
    System.debug('List of Walmart Accounts updated : ' + accIds );
}