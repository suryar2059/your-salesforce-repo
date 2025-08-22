public class UploadImageCtrl {
    
    @AuraEnabled
    public static void publishFileSave(String fileId,String UID){
        if(String.isNotBlank(fileId) && String.isNotBlank(UID)){
            List<Image_Upload__e> imageUploadEvents = new List<Image_Upload__e>();
            imageUploadEvents.add(new Image_Upload__e(File_Id__c=fileId,
                                                      UID__c=UID));
            
            
            // Call method to publish events
            List<Database.SaveResult> results = EventBus.publish(imageUploadEvents);
        }
    }
}