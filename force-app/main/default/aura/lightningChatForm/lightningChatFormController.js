({
    doInit : function(component, event, helper) {
        debugger;
        console.log(component.get("v.TemplateId"));
        console.log(component.get("v.UID"));
       // component.set("v.TemplateId",component.get("v.pageReference").state.c__TemplateId);
        //component.set("v.UID",component.get("v.pageReference").state.uid);
        helper.getTemplateFields(component, event, helper);
    },
    sendItem : function(component, event, helper) {
        debugger;
        component.set("v.isLoading",true);
        var action = component.get("c.insertRecords");
        action.setParams({
            recordsList : JSON.stringify(component.get("v.FormFields"))
        });
        
        action.setCallback(this, function (response) {
            var state = response.getState();
            if (state === "SUCCESS") {                                
            }  else if (state === "INCOMPLETE") {
                console.log("No response from server or client is offline.")
                var myErrMsg='No response from server or client is offline.';
                
            } else if (state === "ERROR") {                
                console.log("Error: ");
            }
            component.set("v.isSubmitted",true);
            component.set("v.isLoading",false);
        });
        $A.enqueueAction(action);      
    }
})