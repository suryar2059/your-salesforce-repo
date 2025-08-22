global without sharing class lightningChatFormCtrl {
    @AuraEnabled
    public static void insertRecords(String recordsList){
        List<Form_Template_Values__c> FormRecords = new List<Form_Template_Values__c>();
        FormRecords = (List<Form_Template_Values__c>)JSON.deserialize(recordsList,List<Form_Template_Values__c>.class);
        Database.insert(FormRecords,false);
     }
    
    @AuraEnabled
    public static List<Object> getFormFields(String TemplateId,String UID){
        List<Form_Template_Values__c> formTemplateValues = [SELECT Id
        FROM Form_Template_Values__c
        WHERE UID__c = :UID];

        if(formTemplateValues != null && !formTemplateValues.isEmpty())
            return new List<Object>{false};

        return [SELECT Id,Field_Name__c
                FROM Form_Template_Fields__c
                WHERE Form_Template__c = :TemplateId];   
          }
}