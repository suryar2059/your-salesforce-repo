public class EmailServiceOutbound {
    public static void sendMailMethod(String mMail ,String mSubject ,String mbody,string recid,Boolean flag){
        string subrec = '';
        if(flag)
            subrec= '('+ recid +')';  
        string opcid ='';
        List<Messaging.SingleEmailMessage> mails =  new List<Messaging.SingleEmailMessage>();  
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();        
        List<String> sendTo = mMail.split(',');
        mail.setToAddresses(sendTo);  
        if(flag){
            String addrUrl='chatemailhandler@w-8zlyvyg49vkhgun0pov35gjzr15nziy9r1imzsp6hkq1fw79v.4r-1wnnvuag.na134.apex.salesforce.com';
            
            mail.setReplyTo(addrUrl); 
        }
        mail.setSenderDisplayName(UserInfo.getName() ); 
        mail.setSubject(mSubject + subrec );
        mail.setHtmlBody(mbody);        
        mails.add(mail);   
        
        if(flag){
            Chats__c relatedChatRec = EmailChatAppCtrl.createChatRecord(recid,mMail,false);
            
            if(relatedChatRec != null)        
                insert new Chat_Message__c(Chat__c = relatedChatRec.Id,Message__c = mbody,UID__c = recid);
        }
        try {
            // Send all emails in the master list
            Messaging.sendEmail(mails);     
        }
        catch(Exception e){
            system.assert(false,e.getLineNumber()+e.getMessage());
            System.debug('Query Issue: ' + e);
        } 
        
    }   
}