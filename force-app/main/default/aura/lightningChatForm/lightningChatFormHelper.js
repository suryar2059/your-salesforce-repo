({
    getTemplateFields : function(component, event, helper) {
        var action = component.get("c.getFormFields");
        action.setParams({
            "TemplateId": component.get("v.TemplateId"),
            "UID": component.get("v.UID")
        });
        
        action.setCallback(this, function (response) {
            debugger;
            var state = response.getState();
            var result = response.getReturnValue();
            if (state === "SUCCESS") {     
                if(result.length > 0){
                        component.set("v.isDuplicate",!result[0]);
                    var tempArr = [];
                    for(var index = 0 ;index < result.length ; index++){
                        tempArr.push({
                            "Form_Template_Fields__c" : result[index].Id,
                            "Form_Template_FieldName__c" : result[index].Field_Name__c,
                            "Form_Template_Fields__r" : {
                                Id : result[index].Id,
                                Field_Name__c : result[index].Field_Name__c
                            },
                            "Answers__c" : "",
                            "UID__c" : component.get("v.UID")
                        })
                    }
                    component.set("v.FormFields",tempArr);
                }
            }  else if (state === "INCOMPLETE") {
                console.log("No response from server or client is offline.")
                var myErrMsg='No response from server or client is offline.';
                
            } else if (state === "ERROR") {                
                console.log("Error: ");
            }
            component.set("v.isLoading",false);
        });
        $A.enqueueAction(action);  
    }
})