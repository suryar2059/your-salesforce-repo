trigger AccountTrigger on Account (after insert) {
  for(Account account : Trigger.New) {
      
      
      if (Trigger.isAfter){
                                            System.debug('Account is: ' + account.name);

           
          // this will get executed in all Afters
          if (Trigger.isUpdate){

              
              // this will get executed only After Update 
          }
          if (Trigger.isInsert){

              // this will 
          }
      }
 }
}