public class Sendsms

{
    
    static String accountSid;
    
    static string token;
    
    static String fromPhNumber;
    
    errorResponseWrapper erw;
    
    static{
        Twillio_Configuration__mdt twillioMetdataRec = [SELECT accountSid__c,Token__c
                                                        FROM Twillio_Configuration__mdt];
        
        accountSid = twillioMetdataRec.accountSid__c;//'AC5f67b6f651bf2ee738903d78e21e698e';
        
        token = twillioMetdataRec.Token__c;//'56aa2e01c7db60e99a7cef7c72b6ab87';
        
        fromPhNumber = '+16122301288';
    }
    
    public static void processSms(String phNumber,String smsBody,String UID,Boolean isChatMesage){
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://api.twilio.com/2010-04-01/Accounts/'+accountSid+'/Messages.json');
        req.setMethod('POST');
        String VERSION  = '3.2.0';
        req.setHeader('X-Twilio-Client', 'salesforce-' + VERSION);
        req.setHeader('User-Agent', 'twilio-salesforce/' + VERSION);
        req.setHeader('Accept', 'application/json');
        req.setHeader('Accept-Charset', 'utf-8');
        req.setHeader('Authorization','Basic '+EncodingUtil.base64Encode(Blob.valueOf(accountSid+':' +token)));
        // system.assert(false,smsBody + '>>>>'+EncodingUtil.urlEncode(smsBody,'UTF-8'));
        req.setBody('To='+EncodingUtil.urlEncode(phNumber,'UTF-8')+'&From='+EncodingUtil.urlEncode(fromPhNumber,'UTF-8')+'&Body='+EncodingUtil.urlEncode(smsBody,'UTF-8'));
        
        Http http = new Http();
        HTTPResponse res = http.send(req);
        System.debug(res.getBody());
        
        if(res.getStatusCode()==201){
            
            if(isChatMesage){
                Chats__c relatedChatRec = EmailChatAppCtrl.createChatRecord(UID,phNumber,true);
                
                if(relatedChatRec != null)
                    insert new Chat_Message__c(Chat__c = relatedChatRec.Id,Message__c = smsBody,UID__c = UID );
            }
        }
        else{
            
            errorResponseWrapper ErrorObj =(errorResponseWrapper)json.deserialize(res.getBody(),errorResponseWrapper.class);
        }
        
    }
    
    public class errorResponseWrapper{
        
        String code;
        
        String message;
        
        String moreInfo;
        
        String status;    
        
    }
}