global class EmailServiceInbound implements Messaging.InboundEmailHandler {
    
    global Messaging.InboundEmailResult handleInboundEmail(Messaging.InboundEmail email, Messaging.InboundEnvelope envelope) {
        Messaging.InboundEmailResult result = new Messaging.InboundEmailresult();
        String myPlainText= '';
        // Add the email plain text into the local variable 
        myPlainText = email.plainTextBody;        
        system.debug('####unique message ID##'+email.messageId);
        
        // For storing Relation Id
        string oppcid ='';
        
        string sss= email.subject;
        System.debug('sss '+ sss);
        string [] a = sss.split('\\(');
        system.debug('a0 ='+ a[0]);
        //system.debug('a1 ='+ a[1]);
        string [] bb = a[1].split('\\)');
        system.debug('bb>>>Final ID>>>> '+bb[0] );
        string subrecid = bb[0] ;
        
        Chats__c relatedChatRec = [SELECT Id FROM Chats__c
                                   WHERE UID__c = :subrecid][0];
        
        insert new Chat_Message__c(Chat__c = relatedChatRec.Id,Message__c = email.plainTextBody,UID__c = subrecid);
        
        return result;
    }
}