public class DefectiveOrderProcessor {
    public List<Account> accounts;
    
    public DefectiveOrderProcessor() {
        accounts = new List<Account>();
    }
    
    public void processAccounts() {
        // Error 1: Query inside a loop (SOQL 101)
        for (Integer i = 0; i < 5; i++) {
            Account acc = [SELECT Id, Name FROM Account LIMIT 1];
            accounts.add(acc);
        }
        
        // Error 2: DML statement inside a loop
        for (Account acc : accounts) {
            acc.Description = 'Updated';
            update acc;
        }
        
        // Error 3: Null pointer exception
        Contact con;
        System.debug(con.LastName);
        
        // Error 4: List index out of bounds
        List<Opportunity> opps = new List<Opportunity>();
        Opportunity opp = opps[0];
    }
}