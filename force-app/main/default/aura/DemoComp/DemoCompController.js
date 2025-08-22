({
    handleClick : function(component, event, helper) {
        var modalBody;
        $A.createComponents([["c:ModalComp", {recordId : component.get("v.recordId")
                                             }]],
                            function(content, status) {
                                if (status === "SUCCESS") {
                                    modalBody = content[0];
                                    component.find('overlayLib').showCustomModal({
                                        header: 'Demo',
                                        body: modalBody, 
                                        showCloseButton: true,
                                        cssClass: "mymodal"
                                    })
                                }                               
                            });
    }
})