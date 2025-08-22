({
    getChannelName : function(objectName) {
        var isSupported = false;
        //If it is custom object, then it is supported
        if(objectName.includes("__c")){//Custom Object
            objectName = objectName.slice(0, -3); //removing __c from the end
            objectName += "__ChangeEvent"; //appending __ChangeEvent in the end of custom object
            isSupported = true;
        } 
        //check if it is one of the supported standard object from static resource
        else {//Standard Object
            return `/event/${objectName}`;            
        }
        if(isSupported === true){//is object supported, return channel name
            return `/data/${objectName}`;
        } else{//if object not supported, return null
            return null;
        }
        
    },
    generateUID : function(component, event, helper){
        return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
            var r = Math.random() * 16 | 0, v = c == 'x' ? r : (r & 0x3 | 0x8);
            return v.toString(16);
        });
    },
    subscribeForVfMessage : function(component, event, helper){
        var vfOrigin = component.get("v.baseURL");
        window.addEventListener("message", $A.getCallback(function(event) {
            if (event.origin !== vfOrigin) {
                 if(event.data === 'Sent'){
                     var utilityAPI = component.find("utilitybar");
                     utilityAPI.setPanelWidth({
                         widthPX: 800
                     });
                     component.set("v.showForm",false);
                 }
                // Not the expected origin: Reject the message!
                return;
            }
            // Handle the message
            console.log(event.data);
        }), false);
    },
    /*sendMessage : function(component, event, helper,UID,message) {
        debugger;
        //Please Reply to this Email to start Chat
        var action = component.get("c.sendMessage");
        action.setParams({
            "toAddress":component.get("v.emailAddress"),
            "Message":message,
            "UID":UID
        });
        
        action.setCallback(this, function(response) {
            var state = response.getState();
            var UID = response.getReturnValue();
            if (state === "SUCCESS") {                
            }
            
        });
        $A.enqueueAction(action);
    },*/
    subscribeToEvent: function(component, event, helper,objectName) {
        debugger;
        var empApi = component.find("empApi");
        // Get the channel name from attribute
        var channel = helper.getChannelName(objectName);
        //fetch latest events
        var replayId = -1;
        var UID = component.get("v.UID");
        
        // Callback function to be passed in the subscribe call.
        // After an event is received, this callback fire a custom
        // event to notify parent component and pass payload object
        var subscribeCallback = function (message) {
            debugger;
            var arr = component.get("v.messages");
            
            if(!message.data.payload.UID__c && (objectName === 'Form_Template_Values__c')){
                helper.getUIDFromApex(component, event, 
                               helper,
                               message.data.payload.ChangeEventHeader.recordIds[0]);
                return;
            }
            
            if(UID.includes(message.data.payload.UID__c)){
                if(objectName === 'Image_Upload__e'){
                    component.set("v.uploadedFileId",message.data.payload.File_Id__c);
                    //arr.push("https://mychatapp-dev-ed.lightning.force.com/lightning/r/ContentDocument/"++"/view");
                }else{
                    if(objectName === 'Form_Template_Values__c'){
                        arr.push(message.data.payload.Form_Template_FieldName__c +' - ' + message.data.payload.Answers__c);
                    }else{
                        /*if(message.data.payload.Year_purchased__c || message.data.payload.Appliance_Model_Number__c || message.data.payload.Asset_Serial_Number__c)
                {
                    arr.push(' - ' + message.data.payload.Appliance_Model_Number__c);
                    arr.push(' - ' + message.data.payload.Year_purchased__c);
                    arr.push(' - ' + message.data.payload.Asset_Serial_Number__c);
                }
                else{*/
                    arr.push(message.data.payload.Message__c);
                    // }
                }
                }
                component.set("v.messages",arr);
            }
            // helper.verifyChat(component,UID,message.data.payload.Chat__c,message.data.payload.Message__c);
            //Display event data in browser console
            console.log("Received [" + message.channel +
                        " : " + message.data.event.replayId + "] payload=" +
                        JSON.stringify(message.data.payload));
        }.bind(this);
        
        
        
        // Register error listener and pass in the error handler function.
        empApi.onError(function(error){
            debugger;
            console.log("Received error ", JSON.stringify(error));
        }.bind(this));
        
        // Subscribe to the channel and save the returned subscription object.
        empApi.subscribe(channel, replayId, subscribeCallback).then(function(value) {
            console.log("Subscribed to channel " + channel);
            component.set("v.subscription", value);
        });
    },    
    getQuestions : function(component, event, helper){
        debugger
        var action = component.get("c.getQuestions");
        action.setCallback(this, function(response) {
                var state = response.getState();
                var questions = response.getReturnValue();
                if (state === "SUCCESS") {
                    if(!$A.util.isEmpty(questions)){
                        let questionsMap = [];
                        questions.forEach(question =>{
                            questionsMap.push({
                                'label' : question,
                                'value' : question
                            })
                        })
                        component.set('v.questionOptions',questionsMap);
                    }
                }
            }

        );
        $A.enqueueAction(action);
    },
    getUIDFromApex : function(component, event, helper,incomingFormTemplateValue){
        var action = component.get("c.fetchUID");  
        action.setParams({FormValueRecId: incomingFormTemplateValue});
        action.setCallback(this, function(response) {
            var state = response.getState();
            var message = response.getReturnValue();
            if (state === "SUCCESS") {
                var UID = component.get("v.UID");
                if(!$A.util.isEmpty(message))
                    if(UID.includes(message.UID__c)){
                        var arr = component.get("v.messages");
                        arr.push(message.Form_Template_FieldName__c +' - ' + message.Answers__c);
                    component.set("v.messages",arr);
                    }
            }
        }
                           
                          );
        $A.enqueueAction(action);
    },
    getAllTemplatesAvailable : function(component, event, helper){
        debugger;
        var action = component.get("c.getAllTemplatesAvailable");        
        action.setCallback(this, function(response) {
            var state = response.getState();
            var Templates = response.getReturnValue();
            if (state === "SUCCESS") {
                if(Templates){
                    var templateOptions = [];
                    for(var index = 0;index < Templates.length;index++){
                        templateOptions.push({
                            label : Templates[index].Name,
                            value : Templates[index].Id,
                        });
                    }
                    component.set("v.formOptions",templateOptions);
                }
            }
        }
                           
                          );
        $A.enqueueAction(action);
    },
    sendEmail : function(component, event, helper) {
        debugger;  
        var UID;
        var isNewUID = false;
        component.set("v.isLoading",true);
        
        if($A.util.isEmpty(component.get("v.UID"))){
            UID = helper.generateUID(component, event, helper);
            component.set("v.UID",UID);
            isNewUID = true
        }
        else
            UID =  component.get("v.UID");
        
        var isForm  = component.get("v.selectedSendingOption") === 'Form';
        var isUpload  = component.get("v.selectedSendingOption") === 'Upload_Data';
        var isSMS = component.get("v.sendingSubOption") === 'Text';
        var ParameterObj = {
            "toAddress":isSMS ? ((component.get("v.contactInfo")).replace(/\(/g, '').replace(/\)/g,'').replace(/-/g,'').replace(/\s+/g, "")) : component.get("v.contactInfo"),
            "isSMS" : isSMS,
            "UID" : UID
            //   "UIDInput" : component.get("v.UID")
        };
        if(isForm){
            var action = component.get("c.sendFormMessage");
            ParameterObj.TemplateId = component.get("v.selectedOption");
        }
        else if(isUpload){
            var action = component.get("c.sendUploadURL");
        }
            else{
                var action = component.get("c.sendQuestionMessage");  
                ParameterObj.Message = component.get("v.selectedOption");
            }
        
        action.setParams(ParameterObj);
        
        action.setCallback(this, function(response) {
            var state = response.getState();
            var UID = response.getReturnValue();
            if (state === "SUCCESS") {
                if(isNewUID)
                    helper.subscribeToEvent(component, event, helper,isUpload ? 'Image_Upload__e' : (!isForm ? 'Chat_Message__c' : 'Form_Template_Values__c'));
                
            }
            component.set("v.isLoading",false);
        });
        $A.enqueueAction(action);
    },
    // Invokes the unsubscribe method on the empApi component
    unsubscribe : function(component, event, helper) {
        // Get the empApi component
        const empApi = component.find('empApi');
        // Get the subscription that we saved when subscribing
        const subscription = component.get('v.subscription');
        
        // Unsubscribe from event
        empApi.unsubscribe(subscription, $A.getCallback(unsubscribed => {
            // Confirm that we have unsubscribed from the event channel
            console.log('Unsubscribed from channel '+ unsubscribed.subscription);
            component.set('v.subscription', null);
        }));
        },
    reset : function(component, event, helper) {
        helper.unsubscribe(component, event, helper);
        component.set("v.showForm",true);
        component.set("v.seconds",0);
        component.set("v.selectedOption","");
        component.set("v.sendingSubOption","");
        component.set("v.showDetails",false);
        component.set("v.UID","");
        component.set("v.messages",[]);
        component.set("v.contactInfo","");
        component.set("v.uploadedFileId","");
    }
        })