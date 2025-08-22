public class EmailChatAppCtrl {

    public static String generateUID(){
        String UID = GuidGenerator.NewGuid();
        return UID;
    }

    @AuraEnabled
    public static List<String> getQuestions() {
        List<String> questions = new List<String>();

        List<Chat_Question__c> chatQuestions = [
                SELECT Question__c
                FROM Chat_Question__c
        ];

        if (!chatQuestions.isEmpty()) {
            for (Chat_Question__c chatQuestion : chatQuestions) {
                questions.add(chatQuestion.Question__c);
            }
        }

        return questions;
    }

    @AuraEnabled
    public static Account returnPhoneNumber(String accId){
        Account accRec = [SELECT Id,Phone,PersonEmail__c
                          FROM Account
                          WHERE Id = :accId][0];
        return accRec;
    }

    public static Chats__c createChatRecord(String UID,String toAddress,Boolean isSMS){
        List<Chats__c> ChatRecList = [SELECT Id
                                      FROM Chats__c
                                      WHERE UID__c = :UID];

        Chats__c ChatRec = new Chats__c();

        if(ChatRecList.isEmpty()){
            ChatRec = new Chats__c(UID__c = UID,User__c = UserInfo.getUserId());
            if(isSMS)
                ChatRec.Customer_Phone__c = toAddress;
            else
                ChatRec.Customer_Email_Address__c = toAddress;
            insert ChatRec;
        }else{
            ChatRec = ChatRecList[0];
        }
         return ChatRec;
    }

    @AuraEnabled
    public static String sendQuestionMessage(String toAddress,Boolean isSMS,String UID,String Message){
        //createChatRecord(UID,toAddress,isSMS);
        if(isSMS)
            Sendsms.processSms(toAddress,Message,UID,true);
        else
            EmailServiceOutbound.sendMailMethod(toAddress,'Please Reply to the mesage',Message,UID,true);
        // if(phoneExists)
        // EmailServiceOutbound.sendMailMethod(toAddress,'Hey you are Chatting with our salesforce Agent',Message,UID,true);
        return toAddress;
    }
    
     @AuraEnabled
    public static String sendUploadURL(String toAddress,Boolean isSMS,String UID){
        //createChatRecord(UID,toAddress,isSMS);
        if(isSMS)
            Sendsms.processSms(toAddress,'https://mycallingapp-developer-edition.na134.force.com/s/?PageName=Upload_Image&UID='+UID,UID,false);
        else
            EmailServiceOutbound.sendMailMethod(toAddress,'Please Upload the File/Image Here','https://mycallingapp-developer-edition.na134.force.com/s/?PageName=Upload_Image&UID='+UID,UID,false);

        //createChatRecord(UID,toAddress,isSMS);
        //   EmailServiceOutbound.sendMailMethod(toAddress,'Hey you are Chatting with our salesforce Agent','https://communicationservice-developer-edition.na134.force.com/?PageName=Chat_App&UID='+UID+'&TemplateId='+TemplateId,UID,false);
        return toAddress;
    }
    
    @AuraEnabled
    public static Form_Template_Values__c fetchUID(String FormValueRecId){
        List<Form_Template_Values__c> formTemplateValues = new List<Form_Template_Values__c>();
        
        formTemplateValues = [SELECT UID__c,Form_Template_FieldName__c,Answers__c
                              FROM Form_Template_Values__c
                              WHERE Id = :FormValueRecId
                              AND UID__c !=null];
        
        if(!formTemplateValues.isEmpty())
            return formTemplateValues[0];
        
        return null;
    }
    
    @AuraEnabled
    public static String sendFormMessage(String toAddress,Boolean isSMS,String UID,String TemplateId){
        //createChatRecord(UID,toAddress,isSMS);
        if(isSMS)
            Sendsms.processSms(toAddress,'https://mycallingapp-developer-edition.na134.force.com/s/?PageName=Chat_App&UID='+UID+'&TemplateId='+TemplateId,UID,false);
           // Sendsms.processSms(toAddress,'https://communicationservice-developer-edition.na134.force.com/?PageName=Chat_App&UID='+UID+'&TemplateId='+TemplateId,UID,false);
        else
            EmailServiceOutbound.sendMailMethod(toAddress,'Please Fill out the Form from the given link','https://mycallingapp-developer-edition.na134.force.com/s/?PageName=Chat_App&UID='+UID+'&TemplateId='+TemplateId,UID,false);

        //createChatRecord(UID,toAddress,isSMS);
        //   EmailServiceOutbound.sendMailMethod(toAddress,'Hey you are Chatting with our salesforce Agent','https://communicationservice-developer-edition.na134.force.com/?PageName=Chat_App&UID='+UID+'&TemplateId='+TemplateId,UID,false);
        return toAddress;
    }

    /* @AuraEnabled
public static Boolean validateRecord(String UID,String ChatId){
for(Chats__c chatMessage : [SELECT id,UID__c
FROM Chats__c
WHERE Id = :ChatId]){
if(chatMessage.UID__c == UID)
return true;
}
return false;
}*/

    @AuraEnabled
    public static List<Form_Template__c> getAllTemplatesAvailable(){
        return [SELECT Id,Name
                FROM Form_Template__c];
    }

}