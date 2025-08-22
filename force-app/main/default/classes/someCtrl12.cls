public without sharing class someCtrl12 {
    @AuraEnabled
    public static void deleteRecords1234(){
        list<Account> acc = [select id from account where id = '0014R00002f7uBI'];
        delete [select id from account where id = '0014R00002f7uBI'];
    }
}