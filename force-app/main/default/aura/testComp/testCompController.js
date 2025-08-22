({
	sendItem : function(component, event, helper) {
//		
  var action = component.get("c.deleteRecords1234");
        
        action.setCallback(this, function (response) {
            debugger;
            var state = response.getState();
            if (state === "SUCCESS") {       
                  console.log("succeses")
            }  else if (state === "INCOMPLETE") {
                console.log("No response from server or client is offline.")
                var myErrMsg='No response from server or client is offline.';
                
            } else if (state === "ERROR") {                
                console.log("Error: ");
            }
        });
        $A.enqueueAction(action);    
	}
})