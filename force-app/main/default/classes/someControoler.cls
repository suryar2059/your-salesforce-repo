global class someControoler {

    public static String selectedEmail{get;set;}
    public  String UIDs{get;set;}
    public Boolean showVideo{get;set;}
    //public Boolean isFrontCamera{get;set;}
    public Boolean isCustomer{get;set;}
    public String sendingOption{get; set;}
     public String PlatformEvtName{get; set;}
     public Account selectedRec{get; set;}

    public someControoler(){
        String accId = Apexpages.currentPage().getParameters().get('recordId');

        if(String.isNotBlank(accId))
        selectedRec = EmailChatAppCtrl.returnPhoneNumber(accId);
        if(Apexpages.currentPage().getParameters().get('showVideo') != null)
            showVideo = Boolean.valueOf(Apexpages.currentPage().getParameters().get('showVideo'));
        else
            showVideo = false;

         if(Apexpages.currentPage().getParameters().get('isCustomer') != null)
            isCustomer = Boolean.valueOf(Apexpages.currentPage().getParameters().get('isCustomer'));
        else
            isCustomer = false;

        if(Apexpages.currentPage().getParameters().get('UID') != null)
            UIDs = Apexpages.currentPage().getParameters().get('UID');
        else
        UIDs = GuidGenerator.NewGuid();
        if(selectedRec != null)
        selectedEmail = selectedRec.Phone;
        PlatformEvtName = 'Chat__e';
       //isFrontCamera = true;
    }

    public PageReference createAttachmentInApex(){
        //Attachment att=new Attachment();
        EventBus.publish(new Image_Captured__e(Image_URI__c = Apexpages.currentPage().getParameters().get('srcURI')));
       // system.assert(false,Apexpages.currentPage().getParameters().get('srcURI'));
      //  att.Body= Blob.valueOf();
        //att.Name='AttachmentTest.jfif';
        //att.parentId='5000x00000BHHxYAAX';
        //att.ContentType = 'application/jfif';
       // system.assert(false,att.Body);
        //insert att;
        return null;
    }

    /*public PageReference changeCameraFlag(){
        isFrontCamera = !isFrontCamera;
        return null;
    }*/

    public List<SelectOption> getOptions() {
        List<SelectOption> options = new List<SelectOption>();
        options.add(new SelectOption('Text','Text'));
        options.add(new SelectOption('Email','Email'));
        return options;
    }

    public Boolean getisVideoUser(){
        return UserInfo.getUserId()=='005f4000004cL0jAAE' ? true : false;
    }

    public void fillOption(){
        if(selectedRec != null)
        selectedEmail = sendingOption == 'Text' ? selectedRec.Phone : selectedRec.PersonEmail__c;
        PlatformEvtName = (sendingOption != 'Text' ? 'Chat__e' : 'Form_Template_Values__e');
    }

    public PageReference insertChats(){
        EventBus.publish(new Chat__e(UID__c = UIDs));
        return null;
    }

    public void sendEmail(){
        if(sendingOption == 'Text')
            Sendsms.processSms(selectedEmail.replaceAll('\\(', '').replaceAll('\\)','').replaceAll('-','').replaceAll('\\s+', ''),'https://surydev-smsservice.cs95.force.com/newVideoChat?UID='+UIDs+'&showVideo=true&isCustomer=true',UIDs,false);
        if(sendingOption == 'Email')
        EmailServiceOutbound.sendMailMethod(selectedEmail,'Hey you are Chatting with our salesforce Agent','https://surydev-smsservice.cs95.force.com/newVideoChat?UID='+UIDs+'&showVideo=true'+'&isCustomer=true',UIDs,false);
    }
}