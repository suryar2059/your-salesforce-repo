global class VideoAssistContoller {

    public static String selectedEmail { get; set; }
    public String UniqueId { get; set; }
    public String UIDs { get; set; }
    public String accId { get; set; }
    public Boolean shareScreen { get; set; }
    public Boolean showVideo { get; set; }
    //public Boolean isFrontCamera{get;set;}
    public Boolean isCustomer { get; set; }
    public String sendingOption { get; set; }
    public String PlatformEvtName { get; set; }
    public Account selectedRec { get; set; }
    public Boolean showMenu { get; set; }

    public VideoAssistContoller() {
        System.debug('sadsad');
        this.showMenu = true;
        if (String.isNotBlank(accId))
            selectedRec = EmailChatAppCtrl.returnPhoneNumber(accId);
        if (showVideo != null)
            showVideo = Boolean.valueOf(showVideo); else
                showVideo = false;

        if (isCustomer != null)
            isCustomer = Boolean.valueOf(isCustomer); else
                isCustomer = false;

        if (String.isBlank(UniqueId))
            UIDs = GuidGenerator.NewGuid(); else
                UIDs = UniqueId;
        if (selectedRec != null)
            selectedEmail = selectedRec.Phone;
        PlatformEvtName = 'Chat__e';
        //isFrontCamera = true;
    }

    public String getBtnName() {
        return 'Invite by Email' + (shareScreen ? '' : '/Text');
    }

    public PageReference createAttachmentInApex() {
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
        if (!shareScreen)
            options.add(new SelectOption('Text', 'Text'));
        options.add(new SelectOption('Email', 'Email'));
        return options;
    }

    public Boolean getisVideoUser() {
        return UserInfo.getUserId() == '005f4000004cL0jAAE' ? true : false;
    }

    public void fillOption() {
        if (selectedRec != null)
            selectedEmail = sendingOption == 'Text' ? selectedRec.Phone : selectedRec.PersonEmail__c;
        PlatformEvtName = (sendingOption != 'Text' ? 'Chat__e' : 'Form_Template_Values__e');
    }

    public PageReference insertChats() {
        EventBus.publish(new Chat__e(UID__c = UIDs));
        return null;
    }

    public void sendEmail() {
        this.showMenu = false;
        if (sendingOption == 'Text')
            Sendsms.processSms(selectedEmail.replaceAll('\\(', '').replaceAll('\\)', '').replaceAll('-', '').replaceAll('\\s+', ''), 'https://communicationservice-developer-edition.na134.force.com/?UID=' + UIDs + '&showVideo=true&isCustomer=true', UIDs, false);
        if (sendingOption == 'Email')
            EmailServiceOutbound.sendMailMethod(selectedEmail, 'Hey you are Chatting with our salesforce Agent', 'https://communicationservice-developer-edition.na134.force.com/?UID=' + UIDs + '&showVideo=true' + '&isCustomer=true' + '&isScreenShare=' + shareScreen, UIDs, false);

    }
}