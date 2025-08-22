public class GenAITest {
    
	public class MyException extends Exception {}
    
    public static void soqlinLoop(){
        List<Account> lstAcc = new List<Account> ();
        for (Integer i=0; i<200; i++){
            lstAcc = [SELECT id from Account];
        }
    }
    
    public static void exceptionTest(){
        throw new myException('Account Type cannot be null');
    }
    
    public static void createAccount(){
        insert new Account();
    }
}