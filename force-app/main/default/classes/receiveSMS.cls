@RestResource(urlMapping='/receiveSMS/*')
global class receiveSMS {
    @HttpPost
    global static void saveSMS() {
        
        // Store the request received
        RestRequest req = RestContext.request;
        
        // Store the HTTP parameters received in a Map
        Map<String, String> smsParams = req.params ;
        
        String fromMobile ;
        String msgBody ;
        Account contactRecord;
        
        // Extract SMS Sender's phone number and store it in a variable
        if (smsParams.containsKey('From')){
            fromMobile = smsParams.get('From').removeStart('+1') ;
        }
        
        // Extract the body of SMS and store it in a variable
        if (smsParams.containsKey('Body')){
            msgBody = smsParams.get('Body') ;
        }
        
        // Identify the contact based on Sender's phone number        
        Chats__c relatedChatRec = [SELECT Id,UID__c FROM Chats__c
                                   WHERE Customer_Phone__c = :fromMobile
                                   order by CreatedDate desc][0];
        
        insert new Chat_Message__c(Chat__c = relatedChatRec.Id,Message__c = msgBody,UID__c = relatedChatRec.UID__c);
        
        // Set the response values for Web Service
        RestContext.response.statusCode = 200;
        RestContext.response.addHeader('Content-Type', 'text/plain');
        RestContext.response.responseBody = Blob.valueOf('Thanks, We have received your SMS and will get back to you soon') ;
    }
}