({
    doInit : function(component, event, helper){
        component.set("v.baseURL",window.location.origin);
        helper.subscribeForVfMessage(component, event, helper);
    },
    changeSendingOptions : function(component, event, helper){
        debugger
        helper.reset(component, event, helper);
            var selectedValue =  event.getSource().get('v.value');
        component.set("v.selectedSendingOption",selectedValue);
        if(selectedValue === 'Form'){
            helper.getAllTemplatesAvailable(component, event, helper);
            // component.set("v.currentFormOption","");
        }
        if(selectedValue === 'Text'){
            helper.getQuestions(component, event, helper);
        }
        component.get("v.UID","");
        component.set("v.messages",[]);
    },
    changeQuestionOptions : function(component, event, helper){
        debugger;
        component.set("v.selectedOption",event.getSource().get('v.value'));
        component.set("v.messages",[]);
    },
    getPhoneNumber : function(component, event, helper){
        debugger
        
        var hostname = window.location.hostname;
        var arr = hostname.split(".");
        var instance = arr[0];
        component.set("v.domainName",hostname);
        
        if(!$A.util.isEmpty(component.get("v.recordId"))){
            debugger;
            var action = component.get("c.returnPhoneNumber");  
            action.setParams({
                accId : component.get("v.recordId")
            });
            
            action.setCallback(this, function(response) {
                debugger;
                var state = response.getState();
                var phoneNumber = response.getReturnValue();
                
                if (state === "SUCCESS") {
                    if(!$A.util.isEmpty(response.getReturnValue())){
                        if(!$A.util.isEmpty(response.getReturnValue().PersonEmail))
                            component.set("v.customerEmail",response.getReturnValue().PersonEmail);
                        if(!$A.util.isEmpty(response.getReturnValue().Phone))
                            component.set("v.customerPhone",response.getReturnValue().Phone);
                    }
                }
                
            });
            $A.enqueueAction(action);
        }       
    },
    changeSendingOption : function(component, event, helper){
        debugger;
        var selectedValue = event.getSource().get('v.value');
        component.set("v.UID","");
        component.set("v.messages","");
        if(selectedValue === 'Send_Form'){
            helper.getAllTemplatesAvailable(component, event, helper);
            // component.set("v.currentFormOption","");
        }else{
            component.set("v.ChatMessage","");
        }
    },
    changeSendingSubOptions : function(component, event, helper) {
        debugger;
        var selectedValue = event.getSource().get('v.value');
        if(selectedValue === 'Email')
            component.set("v.contactInfo",component.get("v.customerEmail"));
        if(selectedValue === 'Text')
            component.set("v.contactInfo",component.get("v.customerPhone"));
    },
    sendData : function(component, event, helper) {
        debugger;
          if(component.get("v.selectedSendingOption") === 'Form' ||
              component.get("v.selectedSendingOption") === 'Text' ||
              component.get("v.selectedSendingOption") === 'Upload_Data') {
              var timerVar = setInterval(()=>{
                  component.set("v.seconds",component.get("v.seconds") + 1);
                  }
              ,1000);

              setTimeout(()=>{
                  clearInterval(timerVar);
              },30000);

              component.set("v.showForm", false);
          }

        helper.sendEmail(component, event, helper);
    },
    reset : function(component, event, helper) {
        component.set("v.selectedSendingOption","");
        helper.reset(component,event,helper);
    }
    /*sendMessage : function(component, event, helper) {
        var selectedValue = component.get("v.value");
        if(selectedValue){
            if(selectedValue === 'SMS'){
                helper.sendEmail(component, event, helper,true);
            }
            else{
                helper.sendEmail(component, event, helper,false);
            }
        }
        
    }*/
})